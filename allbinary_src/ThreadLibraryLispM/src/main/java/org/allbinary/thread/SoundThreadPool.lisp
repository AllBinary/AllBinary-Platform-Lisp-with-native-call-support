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
;;;; package org.allbinary.thread

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass SoundThreadPool (JObject)
  ())

(defvar SoundThreadPool.jcell_instance :jnone)
(defun SoundThreadPool.jstatic_instance ()
  (when (eq SoundThreadPool.jcell_instance :jnone) (setf SoundThreadPool.jcell_instance (ThreadPool.jnew_3 "Sound" 1 (ThreadPool.jstatic_NORMAL_PRIORITY))))
  SoundThreadPool.jcell_instance)
(defun (setf SoundThreadPool.jstatic_instance) (value) (setf SoundThreadPool.jcell_instance value))

(defun SoundThreadPool.jnew_0 ()
  (let ((this (make-instance 'SoundThreadPool)))
    (SoundThreadPool.jinit_0 this)
    this))

(defun SoundThreadPool.jinit_0 (this)
  this)

    
(defun SoundThreadPool.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (SoundThreadPool.jstatic_instance)))))


(JR.classPackage "SoundThreadPool" "org.allbinary.thread")

