;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.media.audio

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass WorkSound (CompositeSound)
  ())

(defvar WorkSound.jcell_soundInterface :jnone)
(defun WorkSound.jstatic_soundInterface ()
  (when (eq WorkSound.jcell_soundInterface :jnone) (setf WorkSound.jcell_soundInterface (WorkSound.jnew_0)))
  WorkSound.jcell_soundInterface)
(defun (setf WorkSound.jstatic_soundInterface) (value) (setf WorkSound.jcell_soundInterface value))

    
(defun WorkSound.jnew_0 ()
  (let ((this (make-instance 'WorkSound)))
    (WorkSound.jinit_0 this)
    this))

(defun WorkSound.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/work.wav") nil)))
  this)

    
(defun WorkSound.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (WorkSound.jstatic_soundInterface)))))
(JR.inheritStatics "WorkSound" "CompositeSound")


(JR.classPackage "WorkSound" "org.allbinary.media.audio")

