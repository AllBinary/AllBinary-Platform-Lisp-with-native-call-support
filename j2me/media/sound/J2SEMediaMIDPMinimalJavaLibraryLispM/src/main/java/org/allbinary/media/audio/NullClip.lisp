;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.media.audio

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass NullClip (JObject)
  ())

(defvar NullClip.jcell_NULL_CONTROL :jnone)
(defun NullClip.jstatic_NULL_CONTROL ()
  (when (eq NullClip.jcell_NULL_CONTROL :jnone) (setf NullClip.jcell_NULL_CONTROL (NullJ2SEControl.jnew_1 (slot-value (BooleanControl.jstatic_Type) 'f_MUTE))))
  NullClip.jcell_NULL_CONTROL)
(defun (setf NullClip.jstatic_NULL_CONTROL) (value) (setf NullClip.jcell_NULL_CONTROL value))

(defun NullClip.jnew_0 ()
  (let ((this (make-instance 'NullClip)))
    (NullClip.jinit_0 this)
    this))

(defun NullClip.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_open_4) (defgeneric jm_open_4 (this p1 p2 p3 p4)))
(defmethod jm_open_4 ((this NullClip) _format _data _offset _bufferSize)
  (declare (ignorable this _format _data _offset _bufferSize))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_open_1) (defgeneric jm_open_1 (this p1)))
(defmethod jm_open_1 ((this NullClip) _stream)
  (declare (ignorable this _stream))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getFrameLength_0) (defgeneric jm_getFrameLength_0 (this)))
(defmethod jm_getFrameLength_0 ((this NullClip))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_getMicrosecondLength_0) (defgeneric jm_getMicrosecondLength_0 (this)))
(defmethod jm_getMicrosecondLength_0 ((this NullClip))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_setFramePosition_1) (defgeneric jm_setFramePosition_1 (this p1)))
(defmethod jm_setFramePosition_1 ((this NullClip) _frames)
  (declare (ignorable this _frames))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_setMicrosecondPosition_1) (defgeneric jm_setMicrosecondPosition_1 (this p1)))
(defmethod jm_setMicrosecondPosition_1 ((this NullClip) _microseconds)
  (declare (ignorable this _microseconds))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_setLoopPoints_2) (defgeneric jm_setLoopPoints_2 (this p1 p2)))
(defmethod jm_setLoopPoints_2 ((this NullClip) _start _end)
  (declare (ignorable this _start _end))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_loop_1) (defgeneric jm_loop_1 (this p1)))
(defmethod jm_loop_1 ((this NullClip) _count)
  (declare (ignorable this _count))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_drain_0) (defgeneric jm_drain_0 (this)))
(defmethod jm_drain_0 ((this NullClip))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_flush_0) (defgeneric jm_flush_0 (this)))
(defmethod jm_flush_0 ((this NullClip))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_start_0) (defgeneric jm_start_0 (this)))
(defmethod jm_start_0 ((this NullClip))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_stop_0) (defgeneric jm_stop_0 (this)))
(defmethod jm_stop_0 ((this NullClip))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_isRunning_0) (defgeneric jm_isRunning_0 (this)))
(defmethod jm_isRunning_0 ((this NullClip))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_isActive_0) (defgeneric jm_isActive_0 (this)))
(defmethod jm_isActive_0 ((this NullClip))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_getFormat_0) (defgeneric jm_getFormat_0 (this)))
(defmethod jm_getFormat_0 ((this NullClip))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (NullAudioFormat.jstatic_NULL_AUDIO_FORMAT)))))

    
(unless (fboundp 'jm_getBufferSize_0) (defgeneric jm_getBufferSize_0 (this)))
(defmethod jm_getBufferSize_0 ((this NullClip))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_available_0) (defgeneric jm_available_0 (this)))
(defmethod jm_available_0 ((this NullClip))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_getFramePosition_0) (defgeneric jm_getFramePosition_0 (this)))
(defmethod jm_getFramePosition_0 ((this NullClip))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_getLongFramePosition_0) (defgeneric jm_getLongFramePosition_0 (this)))
(defmethod jm_getLongFramePosition_0 ((this NullClip))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_getMicrosecondPosition_0) (defgeneric jm_getMicrosecondPosition_0 (this)))
(defmethod jm_getMicrosecondPosition_0 ((this NullClip))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_getLevel_0) (defgeneric jm_getLevel_0 (this)))
(defmethod jm_getLevel_0 ((this NullClip))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 0.0f0))))

    
(unless (fboundp 'jm_getLineInfo_0) (defgeneric jm_getLineInfo_0 (this)))
(defmethod jm_getLineInfo_0 ((this NullClip))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (Info.jnew_2 (JR.className this) (NullAudioFormat.jstatic_NULL_AUDIO_FORMAT))))))

    
(unless (fboundp 'jm_open_0) (defgeneric jm_open_0 (this)))
(defmethod jm_open_0 ((this NullClip))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_close_0) (defgeneric jm_close_0 (this)))
(defmethod jm_close_0 ((this NullClip))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_isOpen_0) (defgeneric jm_isOpen_0 (this)))
(defmethod jm_isOpen_0 ((this NullClip))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_getControls_0) (defgeneric jm_getControls_0 (this)))
(defmethod jm_getControls_0 ((this NullClip))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.newArray nil 0)))))

    
(unless (fboundp 'jm_isControlSupported_1) (defgeneric jm_isControlSupported_1 (this p1)))
(defmethod jm_isControlSupported_1 ((this NullClip) _control)
  (declare (ignorable this _control))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_getControl_1) (defgeneric jm_getControl_1 (this p1)))
(defmethod jm_getControl_1 ((this NullClip) _control)
  (declare (ignorable this _control))
  (let ()
    (block jreturn
        (return-from jreturn (NullClip.jstatic_NULL_CONTROL)))))

    
(unless (fboundp 'jm_addLineListener_1) (defgeneric jm_addLineListener_1 (this p1)))
(defmethod jm_addLineListener_1 ((this NullClip) _listener)
  (declare (ignorable this _listener))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_removeLineListener_1) (defgeneric jm_removeLineListener_1 (this p1)))
(defmethod jm_removeLineListener_1 ((this NullClip) _listener)
  (declare (ignorable this _listener))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "NullClip" "Clip")


(JR.classPackage "NullClip" "org.allbinary.media.audio")

