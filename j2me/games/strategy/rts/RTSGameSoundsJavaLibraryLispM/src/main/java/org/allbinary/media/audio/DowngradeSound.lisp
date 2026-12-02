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

(defclass DowngradeSound (CompositeSound)
  ())

(defvar DowngradeSound.jcell_soundInterface :jnone)
(defun DowngradeSound.jstatic_soundInterface ()
  (when (eq DowngradeSound.jcell_soundInterface :jnone) (setf DowngradeSound.jcell_soundInterface (DowngradeSound.jnew_0)))
  DowngradeSound.jcell_soundInterface)
(defun (setf DowngradeSound.jstatic_soundInterface) (value) (setf DowngradeSound.jcell_soundInterface value))

    
(defun DowngradeSound.jnew_0 ()
  (let ((this (make-instance 'DowngradeSound)))
    (DowngradeSound.jinit_0 this)
    this))

(defun DowngradeSound.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/downgrade.wav") nil)))
  this)

    
(defun DowngradeSound.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (DowngradeSound.jstatic_soundInterface)))))
(JR.inheritStatics "DowngradeSound" "CompositeSound")


(JR.classPackage "DowngradeSound" "org.allbinary.media.audio")

