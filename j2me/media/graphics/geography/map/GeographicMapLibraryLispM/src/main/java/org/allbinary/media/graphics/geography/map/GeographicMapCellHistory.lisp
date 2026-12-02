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

(defclass GeographicMapCellHistory (JObject)
  ((f_logUtil :initform nil)
   (f_booleanFactory :initform nil)
   (f_list :initform nil)
   (f_visitedList :initform nil)
   (f_MISSED_INFO :initform nil)
   (f_animation :initform nil)
   (f_myFontProcessor :initform nil)
   (f_totalVisited :initform 0)
   (f_halfWidth :initform 0)
   (f_fontHeight :initform 0)
   (f_RED :initform 0)))

(defvar GeographicMapCellHistory.jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY :jnone)
(defun GeographicMapCellHistory.jstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY ()
  (when (eq GeographicMapCellHistory.jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY :jnone) (setf GeographicMapCellHistory.jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY (JR.newArray nil 0)))
  GeographicMapCellHistory.jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY)
(defun (setf GeographicMapCellHistory.jstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY) (value) (setf GeographicMapCellHistory.jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY value))

    
(defun GeographicMapCellHistory.jnew_0 ()
  (let ((this (make-instance 'GeographicMapCellHistory)))
    (GeographicMapCellHistory.jinit_0 this)
    this))

(defun GeographicMapCellHistory.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_booleanFactory) (BooleanFactory.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_MISSED_INFO) "Missed")
    (setf (slot-value this 'f_animation) (TextAnimation.jnew_2 (slot-value this 'f_MISSED_INFO) (AnimationBehavior.jm_getInstance_0)))
    (setf (slot-value this 'f_myFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    
    (setf (slot-value this 'f_halfWidth) 0)
    (setf (slot-value this 'f_fontHeight) 0)
    (setf (slot-value this 'f_RED) (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED)))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
        (setf (slot-value this 'f_visitedList) (BasicArrayListD.jnew_0))
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (defgeneric jm_updateMeasurement_1 (this p1)))
(defmethod jm_updateMeasurement_1 ((this GeographicMapCellHistory) _graphics)
  (declare (ignorable this _graphics))
  (let (_font)
  (declare (ignorable _font))
    (block jreturn
        (setf _font (jm_getFont_0 _graphics))
        (setf (slot-value this 'f_fontHeight) (jm_getHeight_0 _font))
        (setf (slot-value this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_getTotalVisited_0) (defgeneric jm_getTotalVisited_0 (this)))
(defmethod jm_getTotalVisited_0 ((this GeographicMapCellHistory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_totalVisited)))))

    
(unless (fboundp 'jm_getTotalNotVisited_0) (defgeneric jm_getTotalNotVisited_0 (this)))
(defmethod jm_getTotalNotVisited_0 ((this GeographicMapCellHistory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- (jm_getSize_0 this) (slot-value this 'f_totalVisited)))))))

    
(unless (fboundp 'jm_getSize_0) (defgeneric jm_getSize_0 (this)))
(defmethod jm_getSize_0 ((this GeographicMapCellHistory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_size_0 (slot-value this 'f_list))))))

    
(unless (fboundp 'jm_trackAll_1) (defgeneric jm_trackAll_1 (this p1)))
(defmethod jm_trackAll_1 ((this GeographicMapCellHistory) _list)
  (declare (ignorable this _list))
  (let (_size _geographicMapCellPosition _index)
  (declare (ignorable _size _geographicMapCellPosition _index))
    (block jreturn
        (setf _size (jm_size_0 _list))
        (jm_ensureCapacity_1 (slot-value this 'f_list) _size)
        (jm_ensureCapacity_1 (slot-value this 'f_visitedList) _size)
        (setf _geographicMapCellPosition nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _geographicMapCellPosition (jm_get_1 _list _index))
            (jm_track_1 this _geographicMapCellPosition))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_track_1) (defgeneric jm_track_1 (this p1)))
(defmethod jm_track_1 ((this GeographicMapCellHistory) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let ()
    (block jreturn
        (if (not (jm_contains_1 (slot-value this 'f_list) _geographicMapCellPosition))
            (progn
            (jm_add_1 (slot-value this 'f_list) _geographicMapCellPosition)
            (jm_add_1 (slot-value this 'f_visitedList) (slot-value (slot-value this 'f_booleanFactory) 'f_FALSE)))))))

    
(unless (fboundp 'jm_getTracked_0) (defgeneric jm_getTracked_0 (this)))
(defmethod jm_getTracked_0 ((this GeographicMapCellHistory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_list)))))

    
(unless (fboundp 'jm_getVisited_0) (defgeneric jm_getVisited_0 (this)))
(defmethod jm_getVisited_0 ((this GeographicMapCellHistory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_visitedList)))))

    
(unless (fboundp 'jm_getAfterIfNotLast_1) (defgeneric jm_getAfterIfNotLast_1 (this p1)))
(defmethod jm_getAfterIfNotLast_1 ((this GeographicMapCellHistory) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let (_localList _index)
  (declare (ignorable _localList _index))
    (block jreturn
        (setf _localList (slot-value this 'f_list))
        (setf _index (jm_indexOf_1 _localList _geographicMapCellPosition))
        (if (> (jm_size_0 _localList) (JR.i32 (+ _index 1)))
            (progn
            (return-from jreturn (jm_get_1 _localList (JR.i32 (+ _index 1))))))
        (return-from jreturn _geographicMapCellPosition))))

    
(unless (fboundp 'jm_getFirstUnvisited_0) (defgeneric jm_getFirstUnvisited_0 (this)))
(defmethod jm_getFirstUnvisited_0 ((this GeographicMapCellHistory))
  (declare (ignorable this))
  (let (_localList _localVisitedList _size _value _index)
  (declare (ignorable _localList _localVisitedList _size _value _index))
    (block jreturn
        (setf _localList (slot-value this 'f_list))
        (setf _localVisitedList (slot-value this 'f_visitedList))
        (setf _size (jm_size_0 _localVisitedList))
        (setf _value nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _value (jm_get_1 (slot-value this 'f_visitedList) _index))
            (if (eq _value (slot-value (slot-value this 'f_booleanFactory) 'f_FALSE))
                (progn
                (return-from jreturn (jm_get_1 _localList _index)))))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn (jm_get_1 _localList 0)))))

    
(unless (fboundp 'jm_getFirstUnvisitedIndex_0) (defgeneric jm_getFirstUnvisitedIndex_0 (this)))
(defmethod jm_getFirstUnvisitedIndex_0 ((this GeographicMapCellHistory))
  (declare (ignorable this))
  (let (_localVisitedList _size _value _index)
  (declare (ignorable _localVisitedList _size _value _index))
    (block jreturn
        (setf _localVisitedList (slot-value this 'f_visitedList))
        (setf _size (jm_size_0 _localVisitedList))
        (setf _value nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _value (jm_get_1 (slot-value this 'f_visitedList) _index))
            (if (eq _value (slot-value (slot-value this 'f_booleanFactory) 'f_FALSE))
                (progn
                (return-from jreturn _index))))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_getInPathButNotTracked_1) (defgeneric jm_getInPathButNotTracked_1 (this p1)))
(defmethod jm_getInPathButNotTracked_1 ((this GeographicMapCellHistory) _pathList)
  (declare (ignorable this _pathList))
  (let (_inPathButNotTrackedList _localList _size _geographicMapCellPosition _index)
  (declare (ignorable _inPathButNotTrackedList _localList _size _geographicMapCellPosition _index))
    (block jreturn
        (setf _inPathButNotTrackedList (BasicArrayListD.jnew_0))
        (setf _localList (slot-value this 'f_list))
        (setf _size (jm_size_0 _pathList))
        (setf _geographicMapCellPosition nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _geographicMapCellPosition (jm_get_1 _pathList _index))
            (if (not (jm_contains_1 _localList _geographicMapCellPosition))
                (progn
                (jm_add_1 _inPathButNotTrackedList _geographicMapCellPosition))))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn _inPathButNotTrackedList))))

    
(unless (fboundp 'jm_isVisited_1) (defgeneric jm_isVisited_1 (this p1)))
(defmethod jm_isVisited_1 ((this GeographicMapCellHistory) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let (_index _value)
  (declare (ignorable _index _value))
    (block jreturn
        (setf _index (jm_indexOf_1 (slot-value this 'f_list) _geographicMapCellPosition))
        (if (/= _index (JR.i32 (- 1)))
            (progn
            (setf _value (jm_get_1 (slot-value this 'f_visitedList) _index))
            (if (eq _value (slot-value (slot-value this 'f_booleanFactory) 'f_TRUE))
                (progn
                (return-from jreturn t))))
            (progn
            nil))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_visit_1) (defgeneric jm_visit_1 (this p1)))
(defmethod jm_visit_1 ((this GeographicMapCellHistory) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let (_index _value _TRUE)
  (declare (ignorable _index _value _TRUE))
    (block jreturn
        (setf _index (jm_indexOf_1 (slot-value this 'f_list) _geographicMapCellPosition))
        (setf _value nil)
        (if (/= _index (JR.i32 (- 1)))
            (progn
            (setf _value (jm_get_1 (slot-value this 'f_visitedList) _index))
            (setf _TRUE (slot-value (slot-value this 'f_booleanFactory) 'f_TRUE))
            (if (not (eq _value _TRUE))
                (progn
                (jm_set_2 (slot-value this 'f_visitedList) _index _TRUE)
                (setf (slot-value this 'f_totalVisited) (JR.i32 (+ (slot-value this 'f_totalVisited) 1)))
                (return-from jreturn t))))
            (progn
            nil))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_isAllVisited_0) (defgeneric jm_isAllVisited_0 (this)))
(defmethod jm_isAllVisited_0 ((this GeographicMapCellHistory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (= (slot-value this 'f_totalVisited) (JR.i32 (- (jm_getSize_0 this) 1)))
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))

    
(unless (fboundp 'jm_isAllVisited2_0) (defgeneric jm_isAllVisited2_0 (this)))
(defmethod jm_isAllVisited2_0 ((this GeographicMapCellHistory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (= (slot-value this 'f_totalVisited) (jm_getSize_0 this))
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))

    
(unless (fboundp 'jm_isPortionVisited_1) (defgeneric jm_isPortionVisited_1 (this p1)))
(defmethod jm_isPortionVisited_1 ((this GeographicMapCellHistory) _basicDecimal)
  (declare (ignorable this _basicDecimal))
  (let (_size _numberRequired _numberNotVisited)
  (declare (ignorable _size _numberRequired _numberNotVisited))
    (block jreturn
        (setf _size (jm_getSize_0 this))
        (setf _numberRequired (JR.idiv (JR.i32 (ash _size (logand (jm_getScaledFactor_0 _basicDecimal) 31))) (jm_getUnscaled_0 _basicDecimal)))
        (setf _numberNotVisited (JR.i32 (- (JR.i32 (- (jm_getSize_0 this) 1)) (slot-value this 'f_totalVisited))))
        (if (> (JR.i32 (- _size _numberNotVisited)) _numberRequired)
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GeographicMapCellHistory))
  (declare (ignorable this))
  (let (_localVisitedList _localFalseBoolean _size _index)
  (declare (ignorable _localVisitedList _localFalseBoolean _size _index))
    (block jreturn
        (setf _localVisitedList (slot-value this 'f_visitedList))
        (setf _localFalseBoolean (slot-value (slot-value this 'f_booleanFactory) 'f_FALSE))
        (setf _size (jm_size_0 _localVisitedList))
        (progn
            (setf _index (JR.i32 (- _size 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (jm_set_2 _localVisitedList _index _localFalseBoolean))
                (setf _index (JR.i32 (- _index 1))))))
        (setf (slot-value this 'f_totalVisited) 0))))

    
(unless (fboundp 'jm_paintNotVisitedRelativeToPoint_3) (defgeneric jm_paintNotVisitedRelativeToPoint_3 (this p1 p2 p3)))
(defmethod jm_paintNotVisitedRelativeToPoint_3 ((this GeographicMapCellHistory) _graphics _tiledLayer _point)
  (declare (ignorable this _graphics _tiledLayer _point))
  (let (_x _y _height)
  (declare (ignorable _x _y _height))
    (block jreturn
        (setf _x (JR.i32 (- (jm_getX_0 _point) (jm_getXP_0 _tiledLayer))))
        (setf _y (JR.i32 (- (jm_getY_0 _point) (jm_getYP_0 _tiledLayer))))
        (if (= (slot-value this 'f_halfWidth) 0)
            (progn
            (setf (slot-value this 'f_halfWidth) (ash (jm_stringWidth_1 (jm_getFont_0 _graphics) (slot-value this 'f_MISSED_INFO)) (- (logand 1 31))))))
        (setf _height (JR.i32 (* 2 (slot-value this 'f_fontHeight))))
        (jm_paintXY_3 (slot-value this 'f_animation) _graphics (JR.i32 (+ _x (slot-value this 'f_halfWidth))) (JR.i32 (+ _y _height))))))

    
(unless (fboundp 'jm_paintNotVisited_2) (defgeneric jm_paintNotVisited_2 (this p1 p2)))
(defmethod jm_paintNotVisited_2 ((this GeographicMapCellHistory) _graphics _geographicMapInterface)
  (declare (ignorable this _graphics _geographicMapInterface))
  (let (_localVisitedList _size _geographicMapCellPosition _isCellVisitedBoolean _index _commonStrings)
  (declare (ignorable _localVisitedList _size _geographicMapCellPosition _isCellVisitedBoolean _index _commonStrings))
    (block jreturn
        (handler-case (progn
            (jm_process_1 (slot-value this 'f_myFontProcessor) _graphics)
            (jm_setColor_1 _graphics (slot-value this 'f_RED))
            (setf _localVisitedList (slot-value this 'f_visitedList))
            (setf _size (jm_size_0 _localVisitedList))
            (setf _geographicMapCellPosition nil)
            (setf _isCellVisitedBoolean nil)
            (progn
                (setf _index _size)
                (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                    (block jcontinue
                (setf _geographicMapCellPosition (jm_get_1 (slot-value this 'f_list) _index))
                (setf _isCellVisitedBoolean (jm_get_1 _localVisitedList _index))
                (if (not (jm_booleanValue_0 _isCellVisitedBoolean))
                    (progn
                    (jm_paintNotVisitedRelativeToPoint_3 this _graphics (jm_getAllBinaryTiledLayer_0 _geographicMapInterface) (jm_getPoint_0 _geographicMapCellPosition)))))))))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (setf _commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value _commonStrings 'f_EXCEPTION) this "paintNotVisited" _e)))))))

    
(unless (fboundp 'jm_init_0) (defgeneric jm_init_0 (this)))
(defmethod jm_init_0 ((this GeographicMapCellHistory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (slot-value this 'f_list))
        (jm_clear_0 (slot-value this 'f_visitedList))
        (setf (slot-value this 'f_totalVisited) 0))))
(JR.inheritStatics "GeographicMapCellHistory" "UpdateMyFontInterface")


(JR.classPackage "GeographicMapCellHistory" "org.allbinary.media.graphics.geography.map")

