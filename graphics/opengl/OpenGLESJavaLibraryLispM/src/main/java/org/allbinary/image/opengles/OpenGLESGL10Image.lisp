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

(defclass OpenGLESGL10Image (OpenGLESImage)
  ((f_textureVertexFloatBuffer :initform nil)
   (f_realOpenGLESImageDraw :initform nil)
   (f_openGLESImageDraw :initform nil)))

    
(defun OpenGLESGL10Image.jnew_3 (_image _bitmapFactory _textureFactory)
  (declare (ignorable _image _bitmapFactory _textureFactory))
  (let ((this (make-instance 'OpenGLESGL10Image)))
    (OpenGLESGL10Image.jinit_3 this _image _bitmapFactory _textureFactory)
    this))

(defun OpenGLESGL10Image.jinit_3 (this _image _bitmapFactory _textureFactory)
  (declare (ignorable this _image _bitmapFactory _textureFactory))
  (let ()
    (block jreturn
        (progn (JR.superInit "OpenGLESImage" 3 this _image _bitmapFactory _textureFactory)
    (setf (slot-value this 'f_textureVertexFloatBuffer) (jm_asFloatBuffer_0 (jm_order_1 (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* (JR.i32 (* 4 4)) 2))) (ByteOrder.jm_nativeOrder_0))))
    (setf (slot-value this 'f_realOpenGLESImageDraw) (OpenGLESImageDraw.jnew_0))
    (setf (slot-value this 'f_openGLESImageDraw) (OpenGLESImageDraw.jm_getInstance_0)) nil)
        (jm_initVertices_0 this)))
  this)

    
(unless (fboundp 'jm_initVertices_0) (defgeneric jm_initVertices_0 (this)))
(defmethod jm_initVertices_0 ((this OpenGLESGL10Image))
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
(defmethod jm_set_1 ((this OpenGLESGL10Image) _gl)
  (declare (ignorable this _gl))
  (let (_gl10)
  (declare (ignorable _gl10))
    (block jreturn
        (setf _gl10 _gl)
        (if (jm_initTexture_1 this _gl10)
            (progn
            (jm_load_6 (slot-value this 'f_textureFactory) _gl10 (GL10.jstatic_GL_TEXTURE_2D) 0 this 0 t)
            (jm_glDisable_1 _gl10 (GL10.jstatic_GL_TEXTURE_2D))
            (setf (slot-value this 'f_openGLESImageDraw) (slot-value this 'f_realOpenGLESImageDraw))
            (jm_logError_2 (OpenGLLogUtil.jm_getInstance_0) _gl10 this))))))

    
(unless (fboundp 'jm_drawRegion_9) (defgeneric jm_drawRegion_9 (this p1 p2 p3 p4 p5 p6 p7 p8 p9)))
(defmethod jm_drawRegion_9 ((this OpenGLESGL10Image) _gl _viewHeight _x_src _y_src _width _height _x _y _z)
  (declare (ignorable this _gl _viewHeight _x_src _y_src _width _height _x _y _z))
  (let ()
    (block jreturn
        (jm_drawRegion_9 (slot-value this 'f_openGLESImageDraw) _gl _viewHeight _x_src _y_src _width _height _x _y _z))))

    
(unless (fboundp 'jm_draw_4) (defgeneric jm_draw_4 (this p1 p2 p3 p4)))
(defmethod jm_draw_4 ((this OpenGLESGL10Image) _gl _x _y _z)
  (declare (ignorable this _gl _x _y _z))
  (let ()
    (block jreturn
        (jm_draw_4 (slot-value this 'f_openGLESImageDraw) _gl _x _y _z))))
(JR.inheritStatics "OpenGLESGL10Image" "OpenGLESImage")


(JR.classPackage "OpenGLESGL10Image" "org.allbinary.image.opengles")

