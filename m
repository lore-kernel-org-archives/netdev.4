Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110718;
	b=w1fs3eAeLNolSXrbsO5SOlu73zxxHpRuqdTAQUAb1ZTEbAyN/GzQ9p+ORo/BvTcRotiu
	 aqtqYxqfHpAzLmhj14tvZg6Xf+2XN/aFBf27Yjd9k0bkxtZ/rqrEVUPBFIiu+SytRa604
	 NOesPpok2XvtxfdYgyCGnCKH87cK+/xAom1Sks4xL8mpI5Oiypq73Cp4KxKyZ07bIjXYx
	 9280TInK7+SwdsNu+C+AzMm9IaLLvnIjGYsRDebU6DUIHbPf/bD9dBul6MqDGbRP15k6o
	 jGOiGZeVcIsfnO6bJmJIr+tU+eYUn43wOHnVMzWZCBJJCgZjX0GpbkxHGBgyjYxBqoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XwsnZZBeTwJkNGytSqhdhnmzthExGEJki6MnMCwMbwg=;
	b=YkYmkHGiTsHr4NEKhbxdLaUWng+/c04SvF1Fb9zqS+Ybu9fsB2778P1Gh0Z1anjufuWx
	 zRzcDrN1+FkWCBe2yyjOiVK6pd0dMJubw0MU9zIHKaXetnNuHDwbc76dJ229/bKvWVANt
	 8hHMQgaXb35yIgnPaBLKC1ym2YZHBKoHp4HbtA1WB4PXVOCFM+G4pmWTWQ6dfmBCk/xYr
	 uRVPRa14SejzR342GjE3/5P4vWlgSG3WuN0ZM09HTgm338bhDEAsCAeKnzVeta4bTR4qn
	 /+Gt1ugY/t3cnbzdqhwInv/TezESBlYRnrfLbizFwKu8ZoHc5QV54OFt31GW/fT0WJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V7FJ7BGg;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74789606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 21:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74789606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V7FJ7BGg
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48df4f7ccf4so167824f8f.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 13:25:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797110717; x=1797715517; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XwsnZZBeTwJkNGytSqhdhnmzthExGEJki6MnMCwMbwg=;
        b=V7FJ7BGg22+FSI+u1lt9vh6KAlEb6v006e484ogrqsv4OCbnxUOEkiYK6fMgKBuVIK
         8+e09ebSG4ZlZyqr9Xjp2B75uP3UFsodFnGs+mmdiDytkRXbU9POh0dsCFy8FlIMQQwB
         6wOW5t23Jy4IhgvRkXF70Sl31gV+J1/v1jI+1trF+Yuaae9YYNGOD81IfVv59FHoJ5N2
         FWhCLpWV/v2CKth7pim7zcN/lzSrpR5REySrNmdC8REPcAC+LuJR9I3TrFZnRoah3r9T
         NhU9NLJvbtDbLrPUiZGyeLRd+CX0Aw45keZoiR92G1h3kl+gbB70gcBiNO1qKUtfTHTW
         xt9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797110717; x=1797715517;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XwsnZZBeTwJkNGytSqhdhnmzthExGEJki6MnMCwMbwg=;
        b=E2H1n/dENFpzHgOPs+YgTkW/onR9DBS9g718AujvQeFF0eBCx9nTDkpAPau2jEWz/l
         oUCmxdIIGJpc1rkV1GOikuJQL4xmPVh7LGohXKQs9nkkOj2QpGkdZ+T7dfri3/8Vj+Fc
         Bq67OAQPiRi2dt3xptH2GfqaN59ofKxC8DalAoEmHs0VO3w24ossi6XYT3IID8cNdlhi
         HJDjBJ7wUT8qRaeo8I0os8KcjV+isCZjMd//TF/q3W+YY8+1p/O6Sw2KvsaYby2GVOOR
         IZdERMWot5U9QShtGCHGf1TALjrIhC/siASgzmaHudfCQZAXalWfTrmsBy3it4M6QHr0
         lvHA==
X-Gm-Message-State: AB4q+uHvUwOmPTJVTEwUT/1rPMv4qDBZZgzpgrirDgI++D1k9jDl1UVa
	mic7qUg7MFc9rJ92DJ6smANWtvoHVpLntccqDgoJwM86z+/nnflirLmxWs4OK0ss
X-Gm-Gg: AZFdTZdDvT2Ctx5tji1nxZ09OSR8E88tY84UXzjhJE1J5DMRAgnkDyw03YtwjUunQ6r
	9n6uOdu6fgIRc1ZnCySVngPPQ1/g4ql9MOaCWh3EeFQx/iRgUEoLB16XQR8ukfI4/lFITfp85ll
	c/nsjdd+UVmvj2R5hIv0WJLvXIYbHOQywMD4AKIUbRO1lKo2p/DQN1VPlU4+9Axcvyegs0XD3tF
	FrHRSDuOO4I7RTrbr8OUXDFVu625Mfn7ALjtf4BbheM7qqmph3Y34N2ZhZRp8appqf+pojO8wwi
	F040oRgkiKTNjP/UaTPRcWnvAh+vovTsK1GPsYE1KQqt9nOaN8PWbYc/mlRny93EB2kvuqGFx50
	+7UuFHb/dOUNpJBymTV8r2SMG1KGEUjd9pODXEXHAQD1YWLci5Esu8xR8fxOI2FqyhN32XOSm0V
	pH8fTWK0Z+UrPSMSAjZiL90NDGpXWTrsdvTgsmJder8pS3xxoxiCqp5xNcY7SHMHF9jHQe1f8Yt
	OQQAfS+wZQoRu9P9QhqD0mc3PDhc04va+esKLYR1RJJlfz5NH9AwfdaOWewc4ZUuBy5Lny9sTzJ
	k2I+qOwjnGhWzAgg3ylGtVmEmnWzF2xblFf55VgMwmGqkM9qAPEaadZY8aro+TRrx6WPTIfBTj8
	CZaY=
X-Received: by 2002:a05:6000:2912:b0:48e:6675:3a77 with SMTP id ffacd0b85a97d-4e4b36676bemr5754252f8f.3.1797110716843;
        Sat, 12 Dec 2026 13:25:16 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:a5ee:2a7b:8661:5c57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e6194598efsm733224f8f.7.2026.12.12.13.25.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 13:25:16 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/2] nfc: nfcmrvl: test NCI_RUNNING in priv->flags
Date: Sun, 13 Dec 2026 00:25:12 +0300
Message-ID: <20261212212514.38464-1-ahmetbilalyazicioglu@gmail.com>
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
in the wrong flags word. Patch 2 fixes that, as v1 did.

With patch 2, nfcmrvl_bulk_complete() dereferences drv_data->priv on
every completion. Probe sets drv_data->priv only after the NFC device
is registered, so a bulk URB can complete while it is still NULL.
Patch 1 closes that window first.

Compile tested only, with W=1 and sparse.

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

