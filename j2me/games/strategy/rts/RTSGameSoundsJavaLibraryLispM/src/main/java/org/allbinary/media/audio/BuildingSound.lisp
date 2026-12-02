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

(defclass BuildingSound (CompositeSound)
  ())

(defvar BuildingSound.jcell_soundInterface :jnone)
(defun BuildingSound.jstatic_soundInterface ()
  (when (eq BuildingSound.jcell_soundInterface :jnone) (setf BuildingSound.jcell_soundInterface (BuildingSound.jnew_0)))
  BuildingSound.jcell_soundInterface)
(defun (setf BuildingSound.jstatic_soundInterface) (value) (setf BuildingSound.jcell_soundInterface value))

    
(defun BuildingSound.jnew_0 ()
  (let ((this (make-instance 'BuildingSound)))
    (BuildingSound.jinit_0 this)
    this))

(defun BuildingSound.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/building.wav") nil)))
  this)

    
(defun BuildingSound.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (BuildingSound.jstatic_soundInterface)))))
(JR.inheritStatics "BuildingSound" "CompositeSound")


(JR.classPackage "BuildingSound" "org.allbinary.media.audio")

