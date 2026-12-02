;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.layer.building.event

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass BuildingEventHandler (BasicEventHandler)
  ())

(defvar BuildingEventHandler.jcell_eventHandler :jnone)
(defun BuildingEventHandler.jstatic_eventHandler ()
  (when (eq BuildingEventHandler.jcell_eventHandler :jnone) (setf BuildingEventHandler.jcell_eventHandler (BuildingEventHandler.jnew_0)))
  BuildingEventHandler.jcell_eventHandler)
(defun (setf BuildingEventHandler.jstatic_eventHandler) (value) (setf BuildingEventHandler.jcell_eventHandler value))

    
(defun BuildingEventHandler.jnew_0 ()
  (let ((this (make-instance 'BuildingEventHandler)))
    (BuildingEventHandler.jinit_0 this)
    this))

(defun BuildingEventHandler.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "BasicEventHandler" 0 this)
  (let ()
    (block jreturn nil))
  this)

    
(defun BuildingEventHandler.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (BuildingEventHandler.jstatic_eventHandler)))))

    
(unless (fboundp 'jm_process_2) (defgeneric jm_process_2 (this p1 p2)))
(defmethod jm_process_2 ((this BuildingEventHandler) _eventObject _eventListenerInterface)
  (declare (ignorable this _eventObject _eventListenerInterface))
  (let (_buildingEventListenerInterface)
  (declare (ignorable _buildingEventListenerInterface))
    (block jreturn
        (setf _buildingEventListenerInterface _eventListenerInterface)
        (jm_onBuildingEvent_1 _buildingEventListenerInterface _eventObject))))
(JR.inheritStatics "BuildingEventHandler" "BasicEventHandler")


(JR.classPackage "BuildingEventHandler" "org.allbinary.game.layer.building.event")

