;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.input

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass SelectedRTSLayersPlayerDowngradeGameInputProcessor (SelectedRTSLayersPlayerGameInputProcessor)
  ())

    
(defun SelectedRTSLayersPlayerDowngradeGameInputProcessor.jnew_1 (_selectedRTSLayersPlayerGameInput)
  (declare (ignorable _selectedRTSLayersPlayerGameInput))
  (let ((this (make-instance 'SelectedRTSLayersPlayerDowngradeGameInputProcessor)))
    (SelectedRTSLayersPlayerDowngradeGameInputProcessor.jinit_1 this _selectedRTSLayersPlayerGameInput)
    this))

(defun SelectedRTSLayersPlayerDowngradeGameInputProcessor.jinit_1 (this _selectedRTSLayersPlayerGameInput)
  (declare (ignorable this _selectedRTSLayersPlayerGameInput))
  (let ()
    (block jreturn
        (progn (JR.superInit "SelectedRTSLayersPlayerGameInputProcessor" 1 this _selectedRTSLayersPlayerGameInput) nil)))
  this)

    
(unless (fboundp 'jm_processEvent_2) (defgeneric jm_processEvent_2 (this p1 p2)))
(defmethod jm_processEvent_2 ((this SelectedRTSLayersPlayerDowngradeGameInputProcessor) _allbinaryLayerManager _gameKeyEvent)
  (declare (ignorable this _allbinaryLayerManager _gameKeyEvent))
  (let ()
    (block jreturn
        (jm_downgrade_0 (slot-value this 'f_selectedRTSLayersPlayerGameInput)))))
(JR.inheritStatics "SelectedRTSLayersPlayerDowngradeGameInputProcessor" "SelectedRTSLayersPlayerGameInputProcessor")


(JR.classPackage "SelectedRTSLayersPlayerDowngradeGameInputProcessor" "org.allbinary.game.input")

