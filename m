Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359762;
	b=QgLsMVh2MYI2C7oozkZyg4t6/oTY9OEEKrzURAl9YmrEap7EeiXgCA0qrhcfMyC2fPVi
	 2m7ps1HH+M1wwZ+X7Rb20JcvpHp5SuJIKiVRFtAb6K+CXurYwVDEqrZKXUildZH4fIMGk
	 qYGFtu/yTBHg+/BpWYW1zz/RBUT7dHKx8eDopMFtg4ny7YNisE+0O34ulMNQVVMuEbq3A
	 NAP7a/96DOeZ14LZB2X4C+ssk+dny3OfOOR0OcTSm3o6W7uDgznMCJtTGuWtTft1zXJXe
	 YkSpmMzf2X/fdmURyWzgPMEcwqBQH8Bds37bu7kMsXgP99frMb6g14Nr0QfUTIGvk+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vhlLsm6UqoXXpPxhu3XnPe28ZmfSYhZbizWP9Q4SpVU=;
	b=CRttwRU2OZGyWGnoOVNyqs9qVJPpvk6MzSgAQFgQJeZMDQkqByweOslSmsX20h1r4Oq3
	 6WLKcQmXyNPSx5oO+GiDaj26e4mqhs53RxFcdPWGjWFL5rzcUGKzYNsrAkvSAHiHhAJyC
	 dg643mGtHk8cSI0XAPi57KIZljEg6Zbgp3y8mfkG0kP/I5PpsiV21SkQrAv3PJRsFosEp
	 h3qA6acM/PMfWFZNr7bNhvlzdsi99rMVii60cqjCiaMsavPT/IWx8ygfzoUvReMsXlE+4
	 UNZDmLVH8chtTq2gS2Vw2ThTKytHTWaIQsHOZOBcVSeoFSuAvUkWnuTJZMTxBZc4m0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aaO4cgur;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB8CB606A327
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 08:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB8CB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aaO4cgur
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cc751eddf25so3175045a12.3
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 00:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798359761; x=1798964561; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vhlLsm6UqoXXpPxhu3XnPe28ZmfSYhZbizWP9Q4SpVU=;
        b=aaO4cgur0nJz54lT5FiTMPU0D8ctgzTkapQWrlHa/u2ArBp884Wu3ogK0s/kLnlVnQ
         CJY/uOFse0nko2WQ1pcEQ4TlSRojZb14c0SGu8LGMI/LabhEl8sN3fwvFOz1ke05U5vq
         yyaVqWpBb/U+6dLJ2vavb7gxA8USRMkBdxeR+W4UPozgfrn9Ow7fIB3d45FrZBXJd5Yb
         qZ9e/GxeWLF7CjEAdQZVxjVOCmFzP+WbrfR5GCHx5VnVcIbzNSpE77yfrjztlYL+W6KT
         W9TRWexJkljn05zNrQlBBmevPplQxlIBWRUTjFPATN/jeMtsXADluDMmhdKovozwuucx
         V3eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798359761; x=1798964561;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vhlLsm6UqoXXpPxhu3XnPe28ZmfSYhZbizWP9Q4SpVU=;
        b=WEivdRbzCzvCQdcv8uCb3Au19mH90xrGHoBXmpmGNwzcgsHbyIxLKho8Ss3CPl6pia
         +8pqQG6lxMwpZqZr9W+5c1pO7Fo9+QOZgc7/ICP+ae5tQAiYrvQsvQVR3mGtWxf236Lt
         01ZarXLz/5BgWkqya+JxSPKL7bnBACM0Qj55WNFlB4ATy+z6pjIETVI6VGb1y7U/n6Rm
         e0g367KVLXVLZrE2CuPphh70BeL4zK/CH1VUJR31YWOp1LTl/ynWLI5X6UcxRwQZEOuT
         pZ3dE3+FnTgesNVbkr3nXqwlrgob4pEMyhLsHC0PwvOZD2Ur4vMDiSigYWBb/PwpuC49
         bAxA==
X-Forwarded-Encrypted: i=1; AL+hErGG5vVpkEzNh0iXaEk7tBuSO8ihg6A+rr4hUMbvDrPYTFBEf7jusUhDSGDlTS+pAVrLDLSTyJg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrIMXs8yVxugDIjuO3Uwmuy9I8+QD8Rf6PANIwBCmSLkzFEoYk
	0tQgsNNccPN6lIrTskf97foqqOUM083u5YL0uz3yOUD2KuKS2y5wyqrfL+Eg7g==
X-Gm-Gg: AZFdTZdVaoWcYeliPQh563j+S7ctk8tIU+gVLFpcD2vXZJTC8Oku9psu3X4NfrWVsvT
	f7neBnR+PQqGk2blt9Ana5wkDKiRS5JZldugJGUnx8zlIz6pImovFhstdbV8X74s25OKPG+YajV
	l8Cj5sO0ra6tudNht3PcBkLnO/JluMHevHE1WS861LrY0daYA8VfQ4cb3Pw5FG6w4OgzTNC3UtV
	voiyImIB9pplqPEMCKhh/DpSxvLfUdiisMynriEM4OF/9WQYkQaWa+FiZREve4WaXbYDkniaRSp
	TEGAS6xllTaHsdww4teotjYtHlF3RYdhUx8pmr/w4y14umK2f9A6bFGPi4DbaKpPxq/NQY6IWzp
	WtcpDm+CiTgTUOVpAMZXiX6MxYOP7JNpuOurVkdUPvnmz0+WJtB+I8Z7TZD0JF4pYeTIkXJVjwM
	Pu9LePQI8PeSIxzoH1b9TrXhyweZzuSzSj/fVe7QUWOZMgleUtISvTB59t6ZcFwsri7w6UwC/Y7
	dUWt43MSCaW9eWIYLxyzQsTPjIkzPl/JRnHwsr3XjxlzaxBzkieTvlp3jl58jICJYqAI0R4YNNy
	tXIGl0dlSgVs0hCH+k+6Fsm4R3zWWtqSj61O52jzfJ8V3A==
X-Received: by 2002:a05:6a20:7f81:b0:42e:8e41:388d with SMTP id adf61e73a8af0-430dffc7e66mr15791095637.49.1798359761123;
        Sun, 27 Dec 2026 00:22:41 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a0ecf04sm1668707a12.28.2026.12.27.00.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:22:40 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 2/2] nfc: nci: clear hci_dev->conn_info on connection close
Date: Sun, 27 Dec 2026 15:22:29 +0700
Message-Id: <20261227082229.4072512-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261227082229.4072512-1-congnt264@gmail.com>
References: <20261227082229.4072512-1-congnt264@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

nci_core_conn_create_rsp_packet() stores a pointer to conn_info in
ndev->hci_dev->conn_info when cur_params.id matches hci_dev->nfcee_id.
When nci_core_conn_close_rsp_packet() frees conn_info, it clears
ndev->rf_conn_info but leaves ndev->hci_dev->conn_info dangling,
causing a use-after-free on subsequent HCI operations.

Clear ndev->hci_dev->conn_info before freeing conn_info.

Fixes: 4aeee6871e8c ("NFC: nci: Add dynamic logical connections support")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 net/nfc/nci/rsp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/nfc/nci/rsp.c b/net/nfc/nci/rsp.c
index 845d00a3d402..45cab70489bd 100644
--- a/net/nfc/nci/rsp.c
+++ b/net/nfc/nci/rsp.c
@@ -376,6 +376,8 @@ static void nci_core_conn_close_rsp_packet(struct nci_dev *ndev,
 			list_del(&conn_info->list);
 			if (conn_info == ndev->rf_conn_info)
 				ndev->rf_conn_info = NULL;
+			if (ndev->hci_dev && conn_info == ndev->hci_dev->conn_info)
+				ndev->hci_dev->conn_info = NULL;
 			devm_kfree(&ndev->nfc_dev->dev, conn_info->dest_params);
 			devm_kfree(&ndev->nfc_dev->dev, conn_info);
 		}
-- 
2.25.1

