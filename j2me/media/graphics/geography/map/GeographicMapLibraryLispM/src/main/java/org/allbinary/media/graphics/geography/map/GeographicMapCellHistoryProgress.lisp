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
;;;; package org.allbinary.media.graphics.geography.map

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GeographicMapCellHistoryProgress (GeographicMapCellHistoryProgressBase)
  ((f_totalVisitedArray :initform nil)
   (f_geographicMapCellHistoryArray :initform nil)))

    
(defun GeographicMapCellHistoryProgress.jnew_1 (_geographicMapCellHistoryArray)
  (declare (ignorable _geographicMapCellHistoryArray))
  (let ((this (make-instance 'GeographicMapCellHistoryProgress)))
    (GeographicMapCellHistoryProgress.jinit_1 this _geographicMapCellHistoryArray)
    this))

(defun GeographicMapCellHistoryProgress.jinit_1 (this _geographicMapCellHistoryArray)
  (declare (ignorable this _geographicMapCellHistoryArray))
  (JR.superInit "GeographicMapCellHistoryProgressBase" 0 this)
    (setf (slot-value this 'f_totalVisitedArray) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_INT_ARRAY))
    (setf (slot-value this 'f_geographicMapCellHistoryArray) (GeographicMapCellHistory.jstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_geographicMapCellHistoryArray) _geographicMapCellHistoryArray)
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_init_0) (defgeneric jm_init_0 (this)))
(defmethod jm_init_0 ((this GeographicMapCellHistoryProgress))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_totalVisitedArray) (JR.tagArray "I" (JR.newArray 0 (length (slot-value this 'f_geographicMapCellHistoryArray))))))))

    
(unless (fboundp 'jm_isAnyProgress_0) (defgeneric jm_isAnyProgress_0 (this)))
(defmethod jm_isAnyProgress_0 ((this GeographicMapCellHistoryProgress))
  (declare (ignorable this))
  (let (_isProgressing _size _currentTotalVisited _totalVisited _index)
  (declare (ignorable _isProgressing _size _currentTotalVisited _totalVisited _index))
    (block jreturn
        (setf _isProgressing nil)
        (setf _size (length (slot-value this 'f_geographicMapCellHistoryArray)))
        (setf _currentTotalVisited 0)
        (setf _totalVisited 0)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _totalVisited (jm_getTotalVisited_0 (aref (slot-value this 'f_geographicMapCellHistoryArray) _index)))
            (setf _currentTotalVisited (aref (slot-value this 'f_totalVisitedArray) _index))
            (if (< _currentTotalVisited _totalVisited)
                (progn
                (setf _isProgressing t)
                (setf (aref (slot-value this 'f_totalVisitedArray) _index) _totalVisited))))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn _isProgressing))))
(JR.inheritStatics "GeographicMapCellHistoryProgress" "GeographicMapCellHistoryProgressBase")


(JR.classPackage "GeographicMapCellHistoryProgress" "org.allbinary.media.graphics.geography.map")

