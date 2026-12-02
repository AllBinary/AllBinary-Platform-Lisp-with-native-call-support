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

(defclass HorizontalRotationManeuverAIFactory (JObject)
  ())

(defun HorizontalRotationManeuverAIFactory.jnew_0 ()
  (let ((this (make-instance 'HorizontalRotationManeuverAIFactory)))
    (HorizontalRotationManeuverAIFactory.jinit_0 this)
    this))

(defun HorizontalRotationManeuverAIFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_3) (defgeneric jm_getInstance_3 (this p1 p2 p3)))
(defmethod jm_getInstance_3 ((this HorizontalRotationManeuverAIFactory) _hashtable _ownerLayerInterface _gameInput)
  (declare (ignorable this _hashtable _ownerLayerInterface _gameInput))
  (let ()
    (block jreturn
        (return-from jreturn (HorizontaRotationManeuverAI.jnew_2 _ownerLayerInterface _gameInput)))))
(JR.inheritStatics "HorizontalRotationManeuverAIFactory" "ArtificialIntelligenceInterfaceFactoryInterface")


(JR.classPackage "HorizontalRotationManeuverAIFactory" "org.allbinary.game.ag.ai")

