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
;;;; package org.allbinary.game.ag.ai

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass NullAI (ArtificialIntelligence)
  ())

    
(defun NullAI.jnew_0 ()
  (let ((this (make-instance 'NullAI)))
    (NullAI.jinit_0 this)
    this))

(defun NullAI.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "ArtificialIntelligence" 0 this)
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_processAI_1) (defgeneric jm_processAI_1 (this p1)))
(defmethod jm_processAI_1 ((this NullAI) _allBinaryLayerManager)
  (declare (ignorable this _allBinaryLayerManager))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "NullAI" "ArtificialIntelligence")


(JR.classPackage "NullAI" "org.allbinary.game.ag.ai")

