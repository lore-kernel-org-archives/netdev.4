Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435094;
	b=iNRfRSza0ViQR+BIz0A3w+DVSW+raXBrKPxQ8AhG7pmVZMQ7xsUVbi5+eqHllCyUrNyc
	 etaKz/QZROI4Ci4VRj36m6rXRS3QEvnBi74z7a5MJh0grCdOzn3b2HDS1bgHIDEoSNTvD
	 CoUiQa2LCp2h5ZJHxkxYaOwYJ4vTSaV0bqSNs6jy5aeDR/fWJDcmETeLjrsFT1j5vvNsK
	 XwVbXb+eu0tTr18/dXgaYt/E6TnNup7OKToGqvAm8dxUh/VwGRxuOGwXQs51og9ZRfxnr
	 IQ7L0SUTdXghqTY3HE1ZEG2YJ6gZOlQHp6r0yMdzVspqPfzZu/wRkWMLzmOVU4GOAMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=B4y+wmh8a5lCsAIC+A4V9WLJloQK1duYp6H19Th3yIk=;
	b=dzr7AjJ+DKnh8d/kGwRGSGxAyg/3N7bABwiJDuFHeHD4Vbhhd67i4K1+HT1sqtUU7R7N
	 5snFqFJCokDBS+Ow4Qh4Qui8XGII/9LuuhVejLNDjgvejYy7h1bPw6s0pJGgprplaILY5
	 nh2FBLnNZwDZQV3y1qRlE8UnnhbjJbqTSlY2jFLXvzN8VlCZqwWcwxdS+2NcQfcu2Ezle
	 aRarqCoYLvMeXclp6nk/pTZ7KX2izD7dcAA1+eziOwgH97quvYwMopZFE4nxL4la9nDMi
	 MQE8kUnOo+16ecoFXYm3RjzQvyMneN5d7T1iE9s5CVgO3R+hnxRzC5YlLHzda1r2uOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRIPqlfo;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA19606A324
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:31:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EA19606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRIPqlfo
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4e8d74d9b51so186757f8f.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:31:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435092; x=1798039892; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4y+wmh8a5lCsAIC+A4V9WLJloQK1duYp6H19Th3yIk=;
        b=HRIPqlfoR6GCh0PxDLpijg9CyxdsNnbGxLrQZE9ZU7NVp42X4OZ5UbNBuJ18RUxg5a
         1s+0OJXfo8O3SzIxzlfDiv1OUPlcNh9DukFW7DqMG/CCvhj0lwBvAljAbLUuNZ8FRqOT
         rDNeJ1bdHDMnFDQhF21wrhRpljrO1r1D0McUgka1kMVCI83WJPgjXavBnYaqJXDxgPUy
         ZHbsrz/wgVx1Rr5H6t1C3K5ynIUqRtcI7sEUKCN91+vpVX8Lx/gVjGiaNZAzaeh8TcDD
         rVleAxRolZhnOuhGqenF7CSUPQmHQoksKgWAnAftGa0gG/5DDNhwuJj7aAICiFceRWQq
         EG7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435092; x=1798039892;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B4y+wmh8a5lCsAIC+A4V9WLJloQK1duYp6H19Th3yIk=;
        b=sqI/cyUJn5scqCIfbzuNgofgn+4lbRvX5zu0tFm+RPDrdLP6BrPVh1Wlf/guc5v3q2
         +IKjVxt+1xBKabAQu+zMeefQEzc76WjOPyUIxbWN6+NAER9fLnjHTo95wp5agR2KhJY1
         3EE+9ysV+sGnrWz87FMQsFUBgfHfGxPPwkuGFCeH/8Ms4Ug7WnAULpvu2w84QFpj0QKU
         jh6dI/NdftacdGF1kgEQaFmiL82qGrWtsHat3spFRoT0IGk4i5S5jAFJxzg8YimDH4Ec
         8Zuee13fC+X7TAJ/mSyG6fG4cj8ZQjBI9x81DduzHaAxdSHZp0hMAfBe9n1JEZsgKsyS
         9Dmw==
X-Gm-Message-State: AB4q+uGTNaP5rnFzd5Dhd307lFW9hhlpekHcGSkjL7Sy5uZEKvVOf18R
	RMlfGtbwZMPQeL1+Kx1cuUJYaZxyBzaOFwrjTT2yRBR/zHwoiLqog4FpEXptAvXk8Kc=
X-Gm-Gg: AZFdTZc0GSqCAOayKYx8ylDXbp9Aqo7rSiJYuIbZrlDxaYfww7nuXarjAxwuaEplOF5
	p4t8JQaZUhB28jgjGOLyvt0XP7zAqYbITj0QV6wE6b85rPUjQfH2H6exZ0ke++G3gV8aKfN3fEy
	/DYcVnsmUpl/JJ2ImHiTuGoFYLJC6c+mOPL0f94RV74U6t5dQLxfcuqksl8MrbFF83R2s1sRktr
	Pyb5JNkk9HDqB/OpwfpGmv/H1lk1zF2W/qCUEtkFxljRcBWYdsvpnQZXDwCcvskGreXqVd70bI+
	5KpzhcxyW5vwkgBM+ze8OmLu+gYkmTrzW7+HNDKJBb3JM4hevfYoEtevQUnE4M/c34dAyY+Dsl3
	wf7HbKytIRV5t8T9QCwJmqnwDISUpWnbT8VDo5YPBM8dNYy/U9zESB47AhBj8Ub5QABMNNoeM9b
	kp774Vo+6W0+NRF05uXkuvEPd6uMqQ/nJZWsxq3ubxx6HEle2itqHhgziIC1QjU4onsNpOfawVR
	ualDewP7t9k6XDKYdqcvoYoPE/sIf518TLTioKDa1UqzFaRjes2Xi4YaHdHBsfKov8Ve9pRsa2X
	uyKskg2mwa22h5yaLSXPymoiPxC1pJ3ZjTteMxbvct3PurIFn053Lhc98njXvkQcWqhVok8YzsT
	bFx1botAInx1Er0mFweeUg1Og
X-Received: by 2002:a05:600d:82e1:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bd92cfd462mr46180975e9.1.1797435092332;
        Wed, 16 Dec 2026 07:31:32 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:21ce:a87c:f7a1:3d77])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm48385365e9.4.2026.12.16.07.31.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:31:31 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: [PATCH net v3 0/2] nfc: nfcmrvl: test NCI_RUNNING in priv->flags
Date: Wed, 16 Dec 2026 18:31:24 +0300
Message-ID: <20261216153126.53277-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nfcmrvl_bulk_complete() and nfcmrvl_resume() test NFCMRVL_NCI_RUNNING
in the wrong flags word. Patch 2 fixes that.

With patch 2, nfcmrvl_bulk_complete() dereferences drv_data->priv on
every completion. Probe sets drv_data->priv only after the NFC device
is registered, so a bulk URB can complete while it is still NULL.
Patch 1 closes that window first.

Compile tested only, with W=1 and sparse.

Changes in v3:
- Patch 2: reworded the commit message after Sashiko review. It no
  longer claims to fix the state after a failed resume: RX stays
  stopped until reopen, as in btusb, and that is a separate issue.
  No code change.
- v2: https://lore.kernel.org/netdev/20261212212514.38464-1-ahmetbilalyazicioglu@gmail.com/

Changes in v2:
- New patch 1: set drv_data->priv in nfcmrvl_usb_nci_open() before
  submitting bulk URBs. Sashiko pointed out that v1 widened this race.
- Patch 2: same code as v1; the changelog now explains why the
  dereference is safe.
- v1: https://lore.kernel.org/netdev/20261209213840.37140-1-ahmetbilalyazicioglu@gmail.com/

This series is independent of these nfcmrvl patches, and they apply
in any order:
https://lore.kernel.org/netdev/20261207082901.75050-1-ahmetbilalyazicioglu@gmail.com/
https://lore.kernel.org/netdev/20261210215701.55858-1-ahmetbilalyazicioglu@gmail.com/

Bilal Yazıcıoğlu (2):
  nfc: nfcmrvl: set drv_data->priv before submitting bulk URBs
  nfc: nfcmrvl: test NCI_RUNNING in priv->flags

 drivers/nfc/nfcmrvl/usb.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

-- 
2.56.0

