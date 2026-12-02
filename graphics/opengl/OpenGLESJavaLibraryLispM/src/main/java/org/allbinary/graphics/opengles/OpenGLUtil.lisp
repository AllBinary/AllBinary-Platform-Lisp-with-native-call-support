;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.opengles

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass OpenGLUtil (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_renderStrings :initform nil)
   (f_canvasStrings :initform nil)
   (f_displayInfoSingleton :initform nil)
   (f_preResourceImageUtil :initform nil)
   (f_lockObject :initform nil)
   (f_anyType :initform nil)
   (f_list :initform nil)
   (f_runnableList :initform nil)
   (f_created :initform nil)
   (f_surfaceCreatedAndInitialized :initform nil)))

(defvar OpenGLUtil.jcell_instance :jnone)
(defun OpenGLUtil.jstatic_instance ()
  (when (eq OpenGLUtil.jcell_instance :jnone) (setf OpenGLUtil.jcell_instance (OpenGLUtil.jnew_0)))
  OpenGLUtil.jcell_instance)
(defun (setf OpenGLUtil.jstatic_instance) (value) (setf OpenGLUtil.jcell_instance value))

(defun OpenGLUtil.jnew_0 ()
  (let ((this (make-instance 'OpenGLUtil)))
    (OpenGLUtil.jinit_0 this)
    this))

(defun OpenGLUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_renderStrings) (RendererStrings.jm_getInstance_0))
    (setf (slot-value this 'f_canvasStrings) (CanvasStrings.jm_getInstance_0))
    (setf (slot-value this 'f_displayInfoSingleton) (DisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_preResourceImageUtil) (PreResourceImageUtil.jm_getInstance_0))
    (setf (slot-value this 'f_lockObject) (SynchObject.jnew_0))
    (setf (slot-value this 'f_anyType) (SynchObject.jnew_0))
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_runnableList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_created) nil)
    (setf (slot-value this 'f_surfaceCreatedAndInitialized) nil)
  this)

    
(defun OpenGLUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (OpenGLUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_onSurfaceCreated_1) (defgeneric jm_onSurfaceCreated_1 (this p1)))
(defmethod jm_onSurfaceCreated_1 ((this OpenGLUtil) _gl)
  (declare (ignorable this _gl))
  (let ()
    (block jreturn
        (handler-case (progn
            (if (not (slot-value this 'f_created))
                (progn
                (setf (slot-value this 'f_created) t)
                (PreLogUtil.jm_put_3 (JR.concat (JR.str (slot-value (CommonLabels.jm_getInstance_0) 'f_START_LABEL)) (jm_toString_0 (OpenGLCapabilities.jm_getInstance_0))) this (slot-value (slot-value this 'f_renderStrings) 'f_ON_SURFACE_CREATED)))))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (slot-value this 'f_renderStrings) 'f_ON_SURFACE_CREATED) _e)))))))

    
(unless (fboundp 'jm_onSurfaceCreated_2) (defgeneric jm_onSurfaceCreated_2 (this p1 p2)))
(defmethod jm_onSurfaceCreated_2 ((this OpenGLUtil) _gl _loadTextures)
  (declare (ignorable this _gl _loadTextures))
  (let ()
    (block jreturn
        (handler-case (progn
            (jm_load_1 _loadTextures _gl)
            (jm_logError_1 (OpenGLLogUtil.jm_getInstance_0) _gl))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (slot-value this 'f_renderStrings) 'f_ON_SURFACE_CREATED) _e)))))))

    
(unless (fboundp 'jm_onSurfaceChanged_2) (defgeneric jm_onSurfaceChanged_2 (this p1 p2)))
(defmethod jm_onSurfaceChanged_2 ((this OpenGLUtil) _gl _graphics)
  (declare (ignorable this _gl _graphics))
  (let (_progressCanvas)
  (declare (ignorable _progressCanvas))
    (block jreturn
        (if (not (slot-value this 'f_surfaceCreatedAndInitialized))
            (progn
            (jm_init_0 _graphics)
            (setf (slot-value this 'f_surfaceCreatedAndInitialized) t)))
        (jm_update_0 _graphics)
        (setf _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (jm_update_1 _progressCanvas _graphics)
        (jm_update_1 (OpenGLImageCacheFactory.jm_getInstance_0) _gl)
        (jm_processRunnables_0 this)
        (jm_set_1 this _gl))))

    
(unless (fboundp 'jm_addImage_1) (defgeneric jm_addImage_1 (this p1)))
(defmethod jm_addImage_1 ((this OpenGLUtil) _image)
  (declare (ignorable this _image))
  (let (_encapsulateImage)
  (declare (ignorable _encapsulateImage))
    (block jreturn
        (setf _encapsulateImage (jm_encapsulate_1 (slot-value this 'f_preResourceImageUtil) _image))
        (if (not (eq _encapsulateImage _image))
            (progn
            (progn
                (jm_add_1 (slot-value this 'f_list) _encapsulateImage))
            (return-from jreturn _encapsulateImage)))
        (return-from jreturn _image))))

    
(unless (fboundp 'jm_clear_0) (defgeneric jm_clear_0 (this)))
(defmethod jm_clear_0 ((this OpenGLUtil))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn
            (jm_clear_0 (slot-value this 'f_list))))))

    
(unless (fboundp 'jm_addRunnable_1) (defgeneric jm_addRunnable_1 (this p1)))
(defmethod jm_addRunnable_1 ((this OpenGLUtil) _runnable)
  (declare (ignorable this _runnable))
  (let ()
    (block jreturn
        (progn
            (if (not (jm_contains_1 (slot-value this 'f_runnableList) _runnable))
                (progn
                (jm_add_1 (slot-value this 'f_runnableList) _runnable)
                (jm_add_1 (slot-value this 'f_displayInfoSingleton) (slot-value (slot-value this 'f_canvasStrings) 'f_SCALED_IMAGES))))))))

    
(unless (fboundp 'jm_processRunnables_0) (defgeneric jm_processRunnables_0 (this)))
(defmethod jm_processRunnables_0 ((this OpenGLUtil))
  (declare (ignorable this))
  (let (_runnable _size _index)
  (declare (ignorable _runnable _size _index))
    (block jreturn
        (progn
            (setf _runnable nil)
            (setf _size (jm_size_0 (slot-value this 'f_runnableList)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index _size) do
                    (block jcontinue
                (setf _runnable (jm_get_1 (slot-value this 'f_runnableList) _index))
                (jm_run_0 _runnable))
                    (setf _index (JR.i32 (+ _index 1))))))
            (jm_clear_0 (slot-value this 'f_runnableList))))))

    
(unless (fboundp 'jm_set_1) (defgeneric jm_set_1 (this p1)))
(defmethod jm_set_1 ((this OpenGLUtil) _gl)
  (declare (ignorable this _gl))
  (let (_size _image _index2)
  (declare (ignorable _size _image _index2))
    (block jreturn
        (setf _size (jm_size_0 (slot-value this 'f_list)))
        (setf _image nil)
        (progn
            (setf _index2 0)
            (block jbreak (loop while (< _index2 _size) do
                (block jcontinue
            (setf _image (jm_get_1 (slot-value this 'f_list) _index2))
            (jm_set_1 _image _gl))
                (setf _index2 (JR.i32 (+ _index2 1)))))))))


(JR.classPackage "OpenGLUtil" "org.allbinary.graphics.opengles")

