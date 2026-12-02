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

(defclass UpgradeSound (CompositeSound)
  ())

(defvar UpgradeSound.jcell_soundInterface :jnone)
(defun UpgradeSound.jstatic_soundInterface ()
  (when (eq UpgradeSound.jcell_soundInterface :jnone) (setf UpgradeSound.jcell_soundInterface (UpgradeSound.jnew_0)))
  UpgradeSound.jcell_soundInterface)
(defun (setf UpgradeSound.jstatic_soundInterface) (value) (setf UpgradeSound.jcell_soundInterface value))

    
(defun UpgradeSound.jnew_0 ()
  (let ((this (make-instance 'UpgradeSound)))
    (UpgradeSound.jinit_0 this)
    this))

(defun UpgradeSound.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/upgrade.wav") nil)))
  this)

    
(defun UpgradeSound.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (UpgradeSound.jstatic_soundInterface)))))
(JR.inheritStatics "UpgradeSound" "CompositeSound")


(JR.classPackage "UpgradeSound" "org.allbinary.media.audio")

