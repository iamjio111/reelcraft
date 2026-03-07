package com.jio.cinematic_reel_ai

import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Canvas
import android.graphics.Color
import android.media.MediaCodec
import android.media.MediaCodecInfo
import android.media.MediaFormat
import android.media.MediaMuxer
import android.view.Surface
import java.io.File
import java.nio.ByteBuffer

class VideoEncoder {

    fun render(images: List<String>, outputPath: String): String {

        val width = 1080
        val height = 1920
        val frameRate = 30
        val secondsPerImage = 3
        val totalFramesPerImage = frameRate * secondsPerImage
        val bitrate = 4_000_000

        val format = MediaFormat.createVideoFormat(
                MediaFormat.MIMETYPE_VIDEO_AVC,
                width,
                height
        )

        format.setInteger(
                MediaFormat.KEY_COLOR_FORMAT,
                MediaCodecInfo.CodecCapabilities.COLOR_FormatSurface
        )

        format.setInteger(MediaFormat.KEY_BIT_RATE, bitrate)
        format.setInteger(MediaFormat.KEY_FRAME_RATE, frameRate)
        format.setInteger(MediaFormat.KEY_I_FRAME_INTERVAL, 1)

        val encoder = MediaCodec.createEncoderByType(
                MediaFormat.MIMETYPE_VIDEO_AVC
        )

        encoder.configure(format, null, null, MediaCodec.CONFIGURE_FLAG_ENCODE)

        val inputSurface: Surface = encoder.createInputSurface()
        encoder.start()

        val muxer = MediaMuxer(outputPath, MediaMuxer.OutputFormat.MUXER_OUTPUT_MPEG_4)

        var trackIndex = -1
        var muxerStarted = false

        val bufferInfo = MediaCodec.BufferInfo()

        val canvas: Canvas

        for (imagePath in images) {

            val bitmap = BitmapFactory.decodeFile(imagePath)

            for (frame in 0 until totalFramesPerImage) {

                val surfaceCanvas = inputSurface.lockCanvas(null)

                surfaceCanvas.drawColor(Color.BLACK)

                val scaledBitmap = Bitmap.createScaledBitmap(bitmap, width, height, true)

                surfaceCanvas.drawBitmap(scaledBitmap, 0f, 0f, null)

                inputSurface.unlockCanvasAndPost(surfaceCanvas)

                drainEncoder(encoder, muxer, bufferInfo).also {
                    if (!muxerStarted && it != null) {
                        trackIndex = muxer.addTrack(it)
                        muxer.start()
                        muxerStarted = true
                    }
                }
            }
        }

        encoder.signalEndOfInputStream()

        drainEncoder(encoder, muxer, bufferInfo)

        encoder.stop()
        encoder.release()

        muxer.stop()
        muxer.release()

        return outputPath
    }

    private fun drainEncoder(
            encoder: MediaCodec,
            muxer: MediaMuxer,
            bufferInfo: MediaCodec.BufferInfo
    ): MediaFormat? {

        while (true) {

            val outputBufferIndex = encoder.dequeueOutputBuffer(bufferInfo, 0)

            if (outputBufferIndex == MediaCodec.INFO_TRY_AGAIN_LATER) {
                return null
            }

            if (outputBufferIndex == MediaCodec.INFO_OUTPUT_FORMAT_CHANGED) {
                return encoder.outputFormat
            }

            if (outputBufferIndex >= 0) {

                val encodedData: ByteBuffer =
                        encoder.getOutputBuffer(outputBufferIndex) ?: continue

                muxer.writeSampleData(0, encodedData, bufferInfo)

                encoder.releaseOutputBuffer(outputBufferIndex, false)
            }
        }
    }
}