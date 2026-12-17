Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470307;
	b=YTFT+bDuiZXjBM9miRwB8qwif24C8ajawtO28kCZRkovopDtrEIjBttu+LcQW3YorhzV
	 2ozemahYREb8yyyKFUc14SUmSr5emtY5Rggpu/LgGxGwNs6+DVY+Kj+IcU5/xmJZKstK3
	 GiBBD/KLPuVAhw5XGYODxnWCjTTN4J+j8uzX2HRa/dXtFchUx8ipAz6TY45FXaJVBFMSX
	 Z8+vry0+mpJLzpbzVWQkqSwUaN8e+lztcim8O3Vl5kZp93V4uTqJ05fcXOvU6+RHw+HuB
	 dfKMfQRz9y1Iupbl4ut+u+4VjteGpE5+RVbxtRal9gUe6Yu6fKZmd160lYfl3eV5w5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470307;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=1l8d3+JfhzSnW2KZFmjdALr63UUU9LMFbHQIFSzGkgs=;
	b=dgutUTianWw7JgFgoGYjVRWZvMvoUrH2TsEGQNyjeCex7v/iH2ZDEoincCISvzpRY0w8
	 z11e90VQf2219EbWeWcs693XPrY0vXSYDYJdD2oQSejX9Tel0QVw3HEDnKs03Uwn04iSD
	 gx08t3CHk8HLWfJ+PXDNiPF4cES08kkwpFJVaPXvlUYURdozAG4lXIpXb/3cG6tevfJUl
	 FB2pJ1NLL0rizO+J0/0eOGVYuUqYfTX36ivXFWyYjp6T/AUOTYOqQf01yivj+831embQW
	 JFL41B+aDwW4atcspa+4qJvdA1ojtUyOBkxA/JBWMm7qqUfkEiGqqiMpyZP85il1UrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ElGo7QHQ;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D54D7606A327
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D54D7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ElGo7QHQ
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-38a43c0b706so287478eec.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:18:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470306; x=1798075106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1l8d3+JfhzSnW2KZFmjdALr63UUU9LMFbHQIFSzGkgs=;
        b=jTJJJoxwnS51yQfjxzExi+xDJRltGFqOq803PmkRpPmyhCpdch9WOQ9ZR7zs0TAtmo
         DNEstT5JjHMelbkwC9KGIh13ZPc7NSH/ZPJABIIZfWq+aOAF5kiZRTQVhjv3XuWhh0FA
         W+uW7lC/PvboeVVCDEQ+3cA6USRjC1RQ5xQdgRbDopOeKRTuGwJlhVZ5KadBr9rX8GuN
         RNINc3DAy09xHUDHaCzLv1GDY7MAXncPAai1G46837bDKMmS2kqoWfX90WVex/Oe0YlI
         kI/Ofi2rwaXoqBNxuksTrzZ54ajO3rqk6AurZaGDhsGi2Tg4GW/wtV3pvrjlqAWNyEd5
         0Ecg==
X-Forwarded-Encrypted: i=1; AL+hErE2YoDWCKpXXBoGi2J19HNq1bqSQA726o0UY7coNykDmhLGYgU7CjI3Qxgn06fa98n8g07VmRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFZTgD/nTOIy1QSchR7oQ1wom7RZ0embcGQ8UX0NFJ2qtyyhHz
	caUN2yVBg+lPqModW+agYIvUONuLMxLG3hmk2XRnbcf8/tB+vNfb98FD0DckFqVNPY44lE7JhP/
	OATVYZbi0Eev7lFwif6VpkoESzEePgOr4QuWx6085m3ETwjhb4pLVQ110wzqkB7kM3szWdFQ0Pk
	YJKAoO7DjQ4OynOb2qJf4FjZRJ/IZdh0o44Ad0QlU5QclxjW4I7C/drcFE4XYQp1hq/pVsCRYFF
	+Y37P27IF1igjKl
X-Gm-Gg: AZFdTZc3AaqX5s/uPYfyaI61GmrSsc4ORRkJwGFBh+6E1QQbqG1ZzSqu5rTPXQG5PJh
	EH6spwXPt32OQnxDW2uEo+deAmbwqCo/mJn8uPDaTDtxjM77Qt81MfMqqf/jzVJDEAedk80SOHK
	XNH/RdfSbNu2q3SUZEW2ksZYg91PC7BmMYz1uIhKpGiNQOyHBDXeZLguxLmBSBSe8Y5h84TyQsK
	U8DGz72w0nQx4212z2G03ZncWE84nWxft74Kh6RO2XxLL/iDxdy2j3LogX1EUYV/SBTe3E/boT4
	HS3tvb3Fi5GdtoeEJ/P0+GoJHnEQm1q1T57c2VGpLQja/4HBwIulw0B0vfzS1/S+xNcSaOldW/Q
	5ONy+dA4ZXM6e6ur1Nw5sE8gL+nut/KWTSfvxM1cLQf0gpHnq3DYTMq594TTsk76xfYLsWOZg48
	9uoox//GgWno0yU4O8OBSfLbvzxSN4lZQKbDwPtUBRV6BvQYMnEqE=
X-Received: by 2002:a05:7300:72cc:b0:386:5adb:ac29 with SMTP id 5a478bee46e88-38a725a143emr166451eec.7.1797470305696;
        Wed, 16 Dec 2026 17:18:25 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a602715f0sm249729eec.10.2026.12.16.17.18.24
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 17:18:25 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e8d663d7aso6023571cf.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:18:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797470304; x=1798075104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1l8d3+JfhzSnW2KZFmjdALr63UUU9LMFbHQIFSzGkgs=;
        b=ElGo7QHQ77kPIA0lx/emFFKYQ0esm77udVQqAapYCJauAxwjU1HajvCY60FUf8v2Nf
         QgOZnMZeajOpluuuyIpktoKmUBGxYxh9wdemqOX6hiXOjRQ1VJmA7/EFWPPBepQnM0Hw
         VlNgyqZIg2R81R3tsWGFYv4znQpRSSeK1qknY=
X-Forwarded-Encrypted: i=1; AL+hErE0YjuuCBhvF3tq3TPZb8oj7sY8go4Pr5ryPNUiSqtJfHlQ7IFXFfINHrtviYioXndZDmVo0o8=@vger.kernel.org
X-Received: by 2002:a05:622a:489b:b0:533:9381:7603 with SMTP id d75a77b69052e-56050ab2b8cmr1149241cf.12.1797470303806;
        Wed, 16 Dec 2026 17:18:23 -0800 (PST)
X-Received: by 2002:a05:622a:489b:b0:533:9381:7603 with SMTP id d75a77b69052e-56050ab2b8cmr1148821cf.12.1797470303257;
        Wed, 16 Dec 2026 17:18:23 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd8a8dsm33078501cf.2.2026.12.16.17.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:18:22 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: stable@vger.kernel.org
Cc: Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	netdev@vger.kernel.org (open list:NETWORKING [GENERAL])
Subject: [PATCH stable 6.12 1/3] tcp: Remove stale locking comment for TFO.
Date: Wed, 16 Dec 2026 17:18:15 -0800
Message-ID: <20261217011817.3157695-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217011817.3157695-1-florian.fainelli@broadcom.com>
References: <20261217011817.3157695-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Kuniyuki Iwashima <kuniyu@google.com>

commit dc1dea796b197aba2c3cae25bfef45f4b3ad46fe upstream.

The listener -> child locking no longer exists in the fast path
since commit e994b2f0fb92 ("tcp: do not lock listener to process
SYN packets").

Let's remove the stale comment for reqsk_fastopen_remove().

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20250923005441.4131554-1-kuniyu@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 net/core/request_sock.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/net/core/request_sock.c b/net/core/request_sock.c
index 9832f4490d2b..31389f875b19 100644
--- a/net/core/request_sock.c
+++ b/net/core/request_sock.c
@@ -53,9 +53,7 @@
  * a simple spin lock - one must consider sock_owned_by_user() and arrange
  * to use sk_add_backlog() stuff. But what really makes it infeasible is the
  * locking hierarchy violation. E.g., inet_csk_listen_stop() may try to
- * acquire a child's lock while holding listener's socket lock. A corner
- * case might also exist in tcp_v4_hnd_req() that will trigger this locking
- * order.
+ * acquire a child's lock while holding listener's socket lock.
  *
  * This function also sets "treq->tfo_listener" to false.
  * treq->tfo_listener is used by the listener so it is protected by the
-- 
2.56.1

