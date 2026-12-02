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

;Many devices don't support this even though it is supposed to
(defclass OpenGLESGL11ExtImage (OpenGLESImage)
  ((f_logUtil :initform nil)
   (f_a :initform 0)
   (f_rectangle :initform nil)))

    
(defun OpenGLESGL11ExtImage.jnew_3 (_image _bitmapFactory _textureFactory)
  (declare (ignorable _image _bitmapFactory _textureFactory))
  (let ((this (make-instance 'OpenGLESGL11ExtImage)))
    (OpenGLESGL11ExtImage.jinit_3 this _image _bitmapFactory _textureFactory)
    this))

(defun OpenGLESGL11ExtImage.jinit_3 (this _image _bitmapFactory _textureFactory)
  (declare (ignorable this _image _bitmapFactory _textureFactory))
  (let ()
    (block jreturn
        (progn (JR.superInit "OpenGLESImage" 3 this _image _bitmapFactory _textureFactory)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
     nil)
        (jm_onDisplayChangeEvent_1 this (slot-value (DisplayInfoSingleton.jm_getInstance_0) 'f_displayChangeEvent))
        (setf (slot-value this 'f_rectangle) (vector 0 (jm_getHeight_0 this) (jm_getWidth_0 this) (JR.i32 (- (jm_getHeight_0 this)))))))
  this)

    
(unless (fboundp 'jm_onDisplayChangeEvent_1) (defgeneric jm_onDisplayChangeEvent_1 (this p1)))
(defmethod jm_onDisplayChangeEvent_1 ((this OpenGLESGL11ExtImage) _displayChangeEvent)
  (declare (ignorable this _displayChangeEvent))
  (let ()
    (block jreturn
        (handler-case (progn
            (jm_putF_3 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_START) this "onResize")
            (setf (slot-value this 'f_a) (JR.i32 (- (jm_getLastHeight_0 (DisplayInfoSingleton.jm_getInstance_0)) (jm_getHeight_0 this)))))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this "onResize" _e)))))))

    
(unless (fboundp 'jm_set_1) (defgeneric jm_set_1 (this p1)))
(defmethod jm_set_1 ((this OpenGLESGL11ExtImage) _gl)
  (declare (ignorable this _gl))
  (let (_gl11)
  (declare (ignorable _gl11))
    (block jreturn
        (jm_onDisplayChangeEvent_1 this (slot-value (DisplayInfoSingleton.jm_getInstance_0) 'f_displayChangeEvent))
        (setf _gl11 _gl)
        (if (jm_initTexture_1 this _gl11)
            (progn
            (jm_load_6 (slot-value this 'f_textureFactory) _gl11 (GL10.jstatic_GL_TEXTURE_2D) 0 this 0 t)
            (jm_glTexParameteriv_4 _gl11 (GL10.jstatic_GL_TEXTURE_2D) (GL11Ext.jstatic_GL_TEXTURE_CROP_RECT_OES) (slot-value this 'f_rectangle) 0)
            (jm_glDisable_1 _gl11 (GL10.jstatic_GL_TEXTURE_2D))
            (jm_logError_2 (OpenGLLogUtil.jm_getInstance_0) _gl11 this))))))

    
(unless (fboundp 'jm_draw_4) (defgeneric jm_draw_4 (this p1 p2 p3 p4)))
(defmethod jm_draw_4 ((this OpenGLESGL11ExtImage) _gl _x _y _z)
  (declare (ignorable this _gl _x _y _z))
  (let (_gl11Ext)
  (declare (ignorable _gl11Ext))
    (block jreturn
        (jm_glEnable_1 _gl (GL10.jstatic_GL_TEXTURE_2D))
        (jm_glBindTexture_2 _gl (GL10.jstatic_GL_TEXTURE_2D) (slot-value (slot-value this 'f_openGLESImageProperties) 'f_textureID))
        (setf _gl11Ext _gl)
        (jm_glDrawTexfOES_5 _gl11Ext (coerce _x 'single-float) (coerce (JR.i32 (- (slot-value this 'f_a) _y)) 'single-float) (coerce _z 'single-float) (coerce (jm_getWidth_0 this) 'single-float) (coerce (jm_getHeight_0 this) 'single-float))
        (jm_glDisable_1 _gl (GL10.jstatic_GL_TEXTURE_2D)))))
(JR.inheritStatics "OpenGLESGL11ExtImage" "OpenGLESImage")


(JR.classPackage "OpenGLESGL11ExtImage" "org.allbinary.image.opengles")

