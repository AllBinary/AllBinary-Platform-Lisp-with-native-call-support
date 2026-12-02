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

(defclass SelectBuildingSound (CompositeSound)
  ())

(defvar SelectBuildingSound.jcell_soundInterface :jnone)
(defun SelectBuildingSound.jstatic_soundInterface ()
  (when (eq SelectBuildingSound.jcell_soundInterface :jnone) (setf SelectBuildingSound.jcell_soundInterface (SelectBuildingSound.jnew_0)))
  SelectBuildingSound.jcell_soundInterface)
(defun (setf SelectBuildingSound.jstatic_soundInterface) (value) (setf SelectBuildingSound.jcell_soundInterface value))

    
(defun SelectBuildingSound.jnew_0 ()
  (let ((this (make-instance 'SelectBuildingSound)))
    (SelectBuildingSound.jinit_0 this)
    this))

(defun SelectBuildingSound.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/select_building.wav") nil)))
  this)

    
(defun SelectBuildingSound.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (SelectBuildingSound.jstatic_soundInterface)))))
(JR.inheritStatics "SelectBuildingSound" "CompositeSound")


(JR.classPackage "SelectBuildingSound" "org.allbinary.media.audio")

