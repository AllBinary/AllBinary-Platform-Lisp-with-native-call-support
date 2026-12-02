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
;;;; package org.allbinary.graphics.opengles.renderer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass EmulatorCustomRenderer (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_renderStrings :initform nil)))

(defun EmulatorCustomRenderer.jnew_0 ()
  (let ((this (make-instance 'EmulatorCustomRenderer)))
    (EmulatorCustomRenderer.jinit_0 this)
    this))

(defun EmulatorCustomRenderer.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_renderStrings) (RendererStrings.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_onSurfaceCreated_2) (defgeneric jm_onSurfaceCreated_2 (this p1 p2)))
(defmethod jm_onSurfaceCreated_2 ((this EmulatorCustomRenderer) _gl _eglConfig)
  (declare (ignorable this _gl _eglConfig))
  (let (_initEmulatorFactory _WAIT_FOR_EMULATOR)
  (declare (ignorable _initEmulatorFactory _WAIT_FOR_EMULATOR))
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_START) this (slot-value (slot-value this 'f_renderStrings) 'f_ON_SURFACE_CREATED))
        (setf _initEmulatorFactory (InitEmulatorFactory.jm_getInstance_0))
        (if (not (jm_isInitEmulator_0 _initEmulatorFactory))
            (progn
            (handler-case (progn
                (setf _WAIT_FOR_EMULATOR "Waiting on Emulator Initialization")
                (block jbreak (loop while (not (jm_isInitEmulator_0 _initEmulatorFactory)) do
                        (block jcontinue
                    (PreLogUtil.jm_put_3 _WAIT_FOR_EMULATOR this (slot-value (slot-value this 'f_renderStrings) 'f_ON_SURFACE_CREATED))
                    (Thread.jm_sleep_1 180)))))
                (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                (jm_put_4 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (slot-value this 'f_renderStrings) 'f_ON_SURFACE_CREATED) _e)))))))))


(JR.classPackage "EmulatorCustomRenderer" "org.allbinary.graphics.opengles.renderer")

