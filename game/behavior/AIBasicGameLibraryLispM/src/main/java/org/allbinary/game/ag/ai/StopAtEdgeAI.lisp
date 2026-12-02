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

(defclass StopAtEdgeAI (BasicAI)
  ())

    
(defun StopAtEdgeAI.jnew_2 (_ownerLayerInterface _gameInput)
  (declare (ignorable _ownerLayerInterface _gameInput))
  (let ((this (make-instance 'StopAtEdgeAI)))
    (StopAtEdgeAI.jinit_2 this _ownerLayerInterface _gameInput)
    this))

(defun StopAtEdgeAI.jinit_2 (this _ownerLayerInterface _gameInput)
  (declare (ignorable this _ownerLayerInterface _gameInput))
  (let ()
    (block jreturn
        (progn (JR.superInit "BasicAI" 2 this _ownerLayerInterface _gameInput) nil)))
  this)

    
(unless (fboundp 'jm_processAI_1) (defgeneric jm_processAI_1 (this p1)))
(defmethod jm_processAI_1 ((this StopAtEdgeAI) _allBinaryLayerManager)
  (declare (ignorable this _allBinaryLayerManager))
  (let (_ownerLayerInterface _velocityInterfaceCompositeInterface _velocityProperties _x _y _x2 _y2 _width _height _displayInfo)
  (declare (ignorable _ownerLayerInterface _velocityInterfaceCompositeInterface _velocityProperties _x _y _x2 _y2 _width _height _displayInfo))
    (block jreturn
        (setf _ownerLayerInterface (jm_getOwnerLayerInterface_0 this))
        (setf _velocityInterfaceCompositeInterface _ownerLayerInterface)
        (setf _velocityProperties (jm_getVelocityProperties_0 _velocityInterfaceCompositeInterface))
        (setf _x (jm_getXP_0 _ownerLayerInterface))
        (setf _y (jm_getYP_0 _ownerLayerInterface))
        (setf _x2 (jm_getX2_0 _ownerLayerInterface))
        (setf _y2 (jm_getY2_0 _ownerLayerInterface))
        (setf _width (jm_getWidth_0 _ownerLayerInterface))
        (setf _height (jm_getHeight_0 _ownerLayerInterface))
        (setf _displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (if (> (JR.i32 (+ _x2 (jm_getScaled_0 (jm_getVelocityXBasicDecimalP_0 _velocityProperties)))) (jm_getLastWidth_0 _displayInfo))
            (progn
            (jm_setPosition_3 _ownerLayerInterface (JR.i32 (- (jm_getLastWidth_0 _displayInfo) _width)) _y (jm_getZP_0 _ownerLayerInterface))
            (jm_setint_1 (jm_getVelocityYBasicDecimalP_0 _velocityProperties) 0)))
        (if (> (JR.i32 (+ _y2 (jm_getScaled_0 (jm_getVelocityYBasicDecimalP_0 _velocityProperties)))) (jm_getLastHeight_0 _displayInfo))
            (progn
            (jm_setPosition_3 _ownerLayerInterface _x (JR.i32 (- (jm_getLastHeight_0 _displayInfo) _height)) (jm_getZP_0 _ownerLayerInterface))
            (jm_setint_1 (jm_getVelocityXBasicDecimalP_0 _velocityProperties) 0)))
        (if (< (JR.i32 (+ _x (jm_getScaled_0 (jm_getVelocityXBasicDecimalP_0 _velocityProperties)))) 0)
            (progn
            (jm_setPosition_3 _ownerLayerInterface 0 _y (jm_getZP_0 _ownerLayerInterface))
            (jm_setint_1 (jm_getVelocityYBasicDecimalP_0 _velocityProperties) 0)))
        (if (< (JR.i32 (+ _y (jm_getScaled_0 (jm_getVelocityYBasicDecimalP_0 _velocityProperties)))) 0)
            (progn
            (jm_setPosition_3 _ownerLayerInterface _x 0 (jm_getZP_0 _ownerLayerInterface))
            (jm_setint_1 (jm_getVelocityXBasicDecimalP_0 _velocityProperties) 0))))))
(JR.inheritStatics "StopAtEdgeAI" "BasicAI")


(JR.classPackage "StopAtEdgeAI" "org.allbinary.game.ag.ai")

