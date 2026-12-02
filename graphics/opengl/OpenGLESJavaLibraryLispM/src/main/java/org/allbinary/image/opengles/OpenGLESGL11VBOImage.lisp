;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.image.opengles

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;This is not actually VBO impl
(defclass OpenGLESGL11VBOImage (OpenGLESImage)
  ((f_glUtil :initform nil)
   (f_textureVertexFloatBuffer :initform nil)
   (f_regionRectangleFloatArray :initform nil)
   (f_regionRectangleVertexFloatBuffer :initform nil)
   (f_regionTextureRectangleFloatArray :initform nil)
   (f_regionTextureVertexFloatBuffer :initform nil)))

    
(defun OpenGLESGL11VBOImage.jnew_3 (_image _bitmapFactory _textureFactory)
  (declare (ignorable _image _bitmapFactory _textureFactory))
  (let ((this (make-instance 'OpenGLESGL11VBOImage)))
    (OpenGLESGL11VBOImage.jinit_3 this _image _bitmapFactory _textureFactory)
    this))

(defun OpenGLESGL11VBOImage.jinit_3 (this _image _bitmapFactory _textureFactory)
  (declare (ignorable this _image _bitmapFactory _textureFactory))
  (let ()
    (block jreturn
        (progn (JR.superInit "OpenGLESImage" 3 this _image _bitmapFactory _textureFactory)
    (setf (slot-value this 'f_glUtil) (GLUtil.jm_getInstance_0))
    (setf (slot-value this 'f_textureVertexFloatBuffer) (jm_asFloatBuffer_0 (jm_order_1 (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* (JR.i32 (* 4 4)) 2))) (ByteOrder.jm_nativeOrder_0))))
    (setf (slot-value this 'f_regionRectangleFloatArray) (vector 0f0 0f0 0f0 0f0 0f0 0f0 0f0 0f0 0f0 0f0 0f0 0f0))
    (setf (slot-value this 'f_regionRectangleVertexFloatBuffer) (jm_asFloatBuffer_0 (jm_order_1 (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* (JR.i32 (* 4 4)) 3))) (ByteOrder.jm_nativeOrder_0))))
    (setf (slot-value this 'f_regionTextureRectangleFloatArray) (JR.tagArray "F" (JR.newArray 0.0f0 8)))
    (setf (slot-value this 'f_regionTextureVertexFloatBuffer) (jm_asFloatBuffer_0 (jm_order_1 (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* (JR.i32 (* 4 4)) 2))) (ByteOrder.jm_nativeOrder_0)))) nil)
        (jm_initVertices_0 this)
        (jm_put_1 (slot-value this 'f_regionRectangleVertexFloatBuffer) (FloatBuffer.jm_wrap_1 (slot-value this 'f_regionRectangleFloatArray)))
        (jm_put_1 (slot-value this 'f_regionTextureVertexFloatBuffer) (FloatBuffer.jm_wrap_1 (slot-value this 'f_regionTextureRectangleFloatArray)))))
  this)

    
(unless (fboundp 'jm_initVertices_0) (defgeneric jm_initVertices_0 (this)))
(defmethod jm_initVertices_0 ((this OpenGLESGL11VBOImage))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_put_1 (slot-value this 'f_textureVertexFloatBuffer) 0f0)
        (jm_put_1 (slot-value this 'f_textureVertexFloatBuffer) 1f0)
        (jm_put_1 (slot-value this 'f_textureVertexFloatBuffer) 1f0)
        (jm_put_1 (slot-value this 'f_textureVertexFloatBuffer) 1f0)
        (jm_put_1 (slot-value this 'f_textureVertexFloatBuffer) 0f0)
        (jm_put_1 (slot-value this 'f_textureVertexFloatBuffer) 0f0)
        (jm_put_1 (slot-value this 'f_textureVertexFloatBuffer) 1f0)
        (jm_put_1 (slot-value this 'f_textureVertexFloatBuffer) 0f0)
        (jm_rewind_0 (slot-value this 'f_textureVertexFloatBuffer)))))

    
(unless (fboundp 'jm_set_1) (defgeneric jm_set_1 (this p1)))
(defmethod jm_set_1 ((this OpenGLESGL11VBOImage) _gl)
  (declare (ignorable this _gl))
  (let (_gl10)
  (declare (ignorable _gl10))
    (block jreturn
        (setf _gl10 _gl)
        (if (jm_initTexture_1 this _gl10)
            (progn
            (jm_load_6 (slot-value this 'f_textureFactory) _gl10 (GL10.jstatic_GL_TEXTURE_2D) 0 this 0 t)
            (jm_glDisable_1 _gl10 (GL10.jstatic_GL_TEXTURE_2D))
            (jm_logError_2 (OpenGLLogUtil.jm_getInstance_0) _gl10 this))))))

    
(unless (fboundp 'jm_drawRegion_9) (defgeneric jm_drawRegion_9 (this p1 p2 p3 p4 p5 p6 p7 p8 p9)))
(defmethod jm_drawRegion_9 ((this OpenGLESGL11VBOImage) _gl _viewHeight _x_src _y_src _width _height _x _y _z)
  (declare (ignorable this _gl _viewHeight _x_src _y_src _width _height _x _y _z))
  (let ()
    (block jreturn
        (setf (aref (slot-value this 'f_regionRectangleFloatArray) 0) (coerce _x 'single-float))
        (setf (aref (slot-value this 'f_regionRectangleFloatArray) 7) (coerce (JR.i32 (- _viewHeight _y)) 'single-float))
        (setf (aref (slot-value this 'f_regionRectangleFloatArray) 1) (- (aref (slot-value this 'f_regionRectangleFloatArray) 7) _height))
        (setf (aref (slot-value this 'f_regionRectangleFloatArray) 3) (+ (coerce _x 'single-float) _width))
        (setf (aref (slot-value this 'f_regionRectangleFloatArray) 4) (aref (slot-value this 'f_regionRectangleFloatArray) 1))
        (setf (aref (slot-value this 'f_regionRectangleFloatArray) 6) (coerce _x 'single-float))
        (setf (aref (slot-value this 'f_regionRectangleFloatArray) 9) (aref (slot-value this 'f_regionRectangleFloatArray) 3))
        (setf (aref (slot-value this 'f_regionRectangleFloatArray) 10) (aref (slot-value this 'f_regionRectangleFloatArray) 7))
        (setf (aref (slot-value this 'f_regionTextureRectangleFloatArray) 0) (/ _x_src (jm_getWidth_0 this)))
        (setf (aref (slot-value this 'f_regionTextureRectangleFloatArray) 1) (/ (+ _y_src _height) (jm_getHeight_0 this)))
        (setf (aref (slot-value this 'f_regionTextureRectangleFloatArray) 2) (/ (+ _x_src _width) (jm_getWidth_0 this)))
        (setf (aref (slot-value this 'f_regionTextureRectangleFloatArray) 3) (aref (slot-value this 'f_regionTextureRectangleFloatArray) 1))
        (setf (aref (slot-value this 'f_regionTextureRectangleFloatArray) 4) (aref (slot-value this 'f_regionTextureRectangleFloatArray) 0))
        (setf (aref (slot-value this 'f_regionTextureRectangleFloatArray) 5) (/ _y_src (jm_getHeight_0 this)))
        (setf (aref (slot-value this 'f_regionTextureRectangleFloatArray) 6) (aref (slot-value this 'f_regionTextureRectangleFloatArray) 2))
        (setf (aref (slot-value this 'f_regionTextureRectangleFloatArray) 7) (aref (slot-value this 'f_regionTextureRectangleFloatArray) 5))
        (jm_position_2 (slot-value this 'f_glUtil) (slot-value this 'f_regionRectangleVertexFloatBuffer) 0)
        (jm_glVertexPointer_4 _gl 3 (GL10.jstatic_GL_FLOAT) 0 (slot-value this 'f_regionRectangleVertexFloatBuffer))
        (jm_glEnableClientState_1 _gl (GL10.jstatic_GL_VERTEX_ARRAY))
        (jm_glEnable_1 _gl (GL10.jstatic_GL_TEXTURE_2D))
        (jm_glBindTexture_2 _gl (GL10.jstatic_GL_TEXTURE_2D) (slot-value (slot-value this 'f_openGLESImageProperties) 'f_textureID))
        (jm_glEnableClientState_1 _gl (GL10.jstatic_GL_TEXTURE_COORD_ARRAY))
        (jm_position_2 (slot-value this 'f_glUtil) (slot-value this 'f_regionTextureVertexFloatBuffer) 0)
        (jm_glTexCoordPointer_4 _gl 2 (GL10.jstatic_GL_FLOAT) 0 (slot-value this 'f_regionTextureVertexFloatBuffer))
        (jm_glDrawArrays_3 _gl (GL10.jstatic_GL_TRIANGLE_STRIP) 0 4)
        (jm_glDisableClientState_1 _gl (GL10.jstatic_GL_VERTEX_ARRAY))
        (jm_glDisableClientState_1 _gl (GL10.jstatic_GL_TEXTURE_COORD_ARRAY))
        (jm_glDisable_1 _gl (GL10.jstatic_GL_TEXTURE_2D)))))

    
(unless (fboundp 'jm_draw_4) (defgeneric jm_draw_4 (this p1 p2 p3 p4)))
(defmethod jm_draw_4 ((this OpenGLESGL11VBOImage) _gl _x _y _z)
  (declare (ignorable this _gl _x _y _z))
  (let ()
    (block jreturn
        (setf (aref (slot-value this 'f_regionRectangleFloatArray) 0) (coerce _x 'single-float))
        (setf (aref (slot-value this 'f_regionRectangleFloatArray) 7) (coerce (JR.i32 (- (jm_getLastHeight_0 (DisplayInfoSingleton.jm_getInstance_0)) _y)) 'single-float))
        (setf (aref (slot-value this 'f_regionRectangleFloatArray) 1) (- (aref (slot-value this 'f_regionRectangleFloatArray) 7) (jm_getHeight_0 this)))
        (setf (aref (slot-value this 'f_regionRectangleFloatArray) 3) (coerce (JR.i32 (+ _x (jm_getWidth_0 this))) 'single-float))
        (setf (aref (slot-value this 'f_regionRectangleFloatArray) 4) (aref (slot-value this 'f_regionRectangleFloatArray) 1))
        (setf (aref (slot-value this 'f_regionRectangleFloatArray) 6) (coerce _x 'single-float))
        (setf (aref (slot-value this 'f_regionRectangleFloatArray) 9) (aref (slot-value this 'f_regionRectangleFloatArray) 3))
        (setf (aref (slot-value this 'f_regionRectangleFloatArray) 10) (aref (slot-value this 'f_regionRectangleFloatArray) 7))
        (jm_position_2 (slot-value this 'f_glUtil) (slot-value this 'f_regionRectangleVertexFloatBuffer) 0)
        (jm_glVertexPointer_4 _gl 3 (GL10.jstatic_GL_FLOAT) 0 (slot-value this 'f_regionRectangleVertexFloatBuffer))
        (jm_glEnableClientState_1 _gl (GL10.jstatic_GL_VERTEX_ARRAY))
        (jm_glEnable_1 _gl (GL10.jstatic_GL_TEXTURE_2D))
        (jm_glBindTexture_2 _gl (GL10.jstatic_GL_TEXTURE_2D) (slot-value (slot-value this 'f_openGLESImageProperties) 'f_textureID))
        (jm_glEnableClientState_1 _gl (GL10.jstatic_GL_TEXTURE_COORD_ARRAY))
        (jm_position_2 (slot-value this 'f_glUtil) (slot-value this 'f_textureVertexFloatBuffer) 0)
        (jm_glTexCoordPointer_4 _gl 2 (GL10.jstatic_GL_FLOAT) 0 (slot-value this 'f_textureVertexFloatBuffer))
        (jm_glDrawArrays_3 _gl (GL10.jstatic_GL_TRIANGLE_STRIP) 0 4)
        (jm_glDisableClientState_1 _gl (GL10.jstatic_GL_VERTEX_ARRAY))
        (jm_glDisableClientState_1 _gl (GL10.jstatic_GL_TEXTURE_COORD_ARRAY))
        (jm_glDisable_1 _gl (GL10.jstatic_GL_TEXTURE_2D)))))
(JR.inheritStatics "OpenGLESGL11VBOImage" "OpenGLESImage")


(JR.classPackage "OpenGLESGL11VBOImage" "org.allbinary.image.opengles")

