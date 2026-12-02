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

(defclass AttackSound (CompositeSound)
  ())

(defvar AttackSound.jcell_soundInterface :jnone)
(defun AttackSound.jstatic_soundInterface ()
  (when (eq AttackSound.jcell_soundInterface :jnone) (setf AttackSound.jcell_soundInterface (AttackSound.jnew_0)))
  AttackSound.jcell_soundInterface)
(defun (setf AttackSound.jstatic_soundInterface) (value) (setf AttackSound.jcell_soundInterface value))

    
(defun AttackSound.jnew_0 ()
  (let ((this (make-instance 'AttackSound)))
    (AttackSound.jinit_0 this)
    this))

(defun AttackSound.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/attack.wav") nil)))
  this)

    
(defun AttackSound.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (AttackSound.jstatic_soundInterface)))))
(JR.inheritStatics "AttackSound" "CompositeSound")


(JR.classPackage "AttackSound" "org.allbinary.media.audio")

