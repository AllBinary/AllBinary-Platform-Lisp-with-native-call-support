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

(defclass NullAudioFormat (JObject)
  ())

(defvar NullAudioFormat.jcell_NULL_AUDIO_FORMAT :jnone)
(defun NullAudioFormat.jstatic_NULL_AUDIO_FORMAT ()
  (when (eq NullAudioFormat.jcell_NULL_AUDIO_FORMAT :jnone) (setf NullAudioFormat.jcell_NULL_AUDIO_FORMAT (AudioFormat.jnew_7 (slot-value (AudioFormat.jstatic_Encoding) 'f_PCM_UNSIGNED) 0.0f0 0 0 0 0.0f0 nil)))
  NullAudioFormat.jcell_NULL_AUDIO_FORMAT)
(defun (setf NullAudioFormat.jstatic_NULL_AUDIO_FORMAT) (value) (setf NullAudioFormat.jcell_NULL_AUDIO_FORMAT value))

(defun NullAudioFormat.jnew_0 ()
  (let ((this (make-instance 'NullAudioFormat)))
    (NullAudioFormat.jinit_0 this)
    this))

(defun NullAudioFormat.jinit_0 (this)
  this)


(JR.classPackage "NullAudioFormat" "org.allbinary.media.audio")

