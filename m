Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939825;
	b=EmfJifKneMz9RSaSZfUwY+ci+C+mo0rRM+bRv41+QCWwjuhNmUjhwM2GvMSnM13KpSU2
	 lNqx89M096F/WnO9NkT3CQ6pbIJbDZBMff+rk8iLjD+e8A92J30q6d2aZ8+3z/k23laaK
	 iHfy9Rslx4P6FnRShndbW0epBc6CfKiRwz41WLdp2qasg7tw+yUYdpz5TkEy50QwKusMg
	 V0hG/QUxlnXzqgcSKo14sBRjoHRSdGVOg1YWUQHhS+qJ6O2UIgOw70lkExrb4PSJ/y/hr
	 NccPWaIAyjjq6AJQ1/qIBKtARx7m+JJnuyxi/YrTwj5L37DAKfkc32pVAQeBzzw4iGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1jPrHHuDeS09s2AqoHxwgdLhkw6+dzY6Af1jWpRfgwU=;
	b=OWL/qMxBwvihOJL34z81krzTp2SsYOxVH0sMVLNLXlBF4/r3CfojZiSzXn3RXefcZCVw
	 y5aZK8WUojOXc7w1N49FI/PJ85sQjHuQZ+3xidiLQgmSl+6IgSDzZAB/K2eVTaSgjzeAr
	 M8z4RheueCwrfsJm7SDaYDedb0tiA/RSz38XsLwq7gpXE7//nF2o6Fz1qEK4ZeSGjANLf
	 SnarF6ogM+X4hZ6MmfVDOTfmX31QlBIoMOZtdfVjSDj6Qa6UVjSy6S/shoA0G+5u6v1GC
	 9/mxQS7Sg7MjVextf2A/Lfjvk8ba6Mljg/Tnk35XOvPMj4C2pJTPK/LiHiVRG/NG1UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmmwXXns;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6938B606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6938B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmmwXXns
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-49355a50d11so17946f8f.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796939824; x=1797544624; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1jPrHHuDeS09s2AqoHxwgdLhkw6+dzY6Af1jWpRfgwU=;
        b=lmmwXXns6dkw+grk8Tu3dtMjPLNTlBYudR3MHanmts4eUN71fFkWQ9CutFAMGIh8mr
         Dhp9DAQFC1j9UYgOkzE2+fBrkuXfwFii9pZNMxBzmR4eBCRLiZy3FX/8d1sTBsPNTiR+
         RQERTJmYFfXrnrJzQ6KbiVR1aULd+iBGGdCAnZw+H45tcYi7vh+AK2nH6L6PWfmtkKEg
         TVuFWXGs9TsdvVkC/fu5S5dcE8tH3UGiohjPHpHkNDK3VothyzSFGL/DA8bXsZQwIl4I
         x2wFDM0nfaR3x4DIpUtMgKedfeOAwG0OWnv5qWeYi7iMaZ43zmLeUmDXdmhzSYSZPPt+
         Fkvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939824; x=1797544624;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1jPrHHuDeS09s2AqoHxwgdLhkw6+dzY6Af1jWpRfgwU=;
        b=LAFwWIhrcxOU7aXCJDzQT6Y9EVnyAz2LI4T4/8TnTqdz/bnGDXQgLsLtMhWbFy8jYC
         boZJULz1ZQFcSnLZzzJQA3NU1T8wDEdMplViqJhzaDkH+hYNJrpex0giStgCVsOl0PG9
         8KAf0p/wpO/4OeGkWcX5CRvUxeMJehgWG3u4rlkFkKQvcEn+WRHyPQP6gEsOhnlTkr/y
         9AQVjpzk5JfDG/ccW6mb4SCaRGrhiraGW7FxXxEk8BM+/d9D1ujAlfXrNnihi9NxALp9
         EVPBQRwbR64mz3yOlL4Zb89eq5bLMArgxDLcGDGGtQ6v2vYU4ga4si3rnkqvk5mY/Q0M
         JAWQ==
X-Gm-Message-State: AB4q+uGVBrtVpw1KyAnJCMpw2JRoQdLcuK4v0dyM7w+N46yk1c4uFRf4
	bIREs/rZhy8dcyZPLZId4Me/XecHsKEW0ai8gHdpSQUQ48/wzcKe16iRm0grHCkVEJ0=
X-Gm-Gg: AZFdTZeXKSkKYBhRuW15ZnqqlykQSQQMbAgL28Ax2ew3X+dHkJF52q9Kcg0qtdLkFPr
	y7XcAeViyHz9o/+qTFX96rtzh5+3iVNg1Opk52kq2aGrRuWo9NNfvFoFnXF4xxM9xBNddjNCRoE
	AC6BjaQapx34RBRSIfk4K91BOTUXbVkFCp8SXYtCH+TELI/WsXDWhwKyD+QN3iixA6XFty0LS64
	2uMVAKju3qnpPydpGOBs8SJByO95SBlrCA7Fw1dwLo/5CYGF9O+Tl581PEW05+/G+DYipMnYFZJ
	QQ+4YXROlvECLtzG9c3iLcvDaURald6tb0h4+DFUDblBN9LsRVRvdCf8neqB1SQhZNRqJByrEX1
	v3EErB/Lh39ThreaxZYdkvQuVOaUeouOk0/FsZr0r4JZsRDTl3w2AW74kDzYcOX03yFHDb/2jfp
	CHgrzMG1m0m0ZurV0sRxMfjz6CEhC7q4/YqLUtrHsQqzHhkJFUfmCP5ldLz35M1Hb1OuSpw76u0
	ikqj7ibLXsb3x3E5c+94N2zuqyhySnofXiVHNmOxJMbnPzYvddx4c8wMMPgKg9mozJb2Y47c3Dq
	4VgoV3O8v3Njt9tEgJYgoxBT/S5hQa1eLRyvEtDPgCVP65gZbP1WqDXBfuMQj8vZZn7subVyC1c
	=
X-Received: by 2002:a05:6000:220d:b0:4e3:738e:b903 with SMTP id ffacd0b85a97d-4e3738ebafbmr63066f8f.0.1796939823789;
        Thu, 10 Dec 2026 13:57:03 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:6d4e:45c9:496d:85fc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290baa3sm990372f8f.46.2026.12.10.13.57.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 13:57:03 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 0/2] nfc: nfcmrvl: fix error handling in nfcmrvl_usb_nci_send()
Date: Fri, 11 Dec 2026 00:56:59 +0300
Message-ID: <20261210215701.55858-1-ahmetbilalyazicioglu@gmail.com>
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

nfcmrvl_usb_nci_send() does not clean up correctly when it fails.
Patch 1 frees the skb on its three error paths. Patch 2 drops
tx_in_flight when usb_submit_urb() fails, so the device can still
autosuspend.

Both issues were found by Sashiko while reviewing an earlier nfcmrvl
patch. Compile tested only, with W=1 and sparse.

This series is independent of these two nfcmrvl patches, and they
apply in any order:
https://lore.kernel.org/netdev/20261207082901.75050-1-ahmetbilalyazicioglu@gmail.com/
https://lore.kernel.org/netdev/20261209213840.37140-1-ahmetbilalyazicioglu@gmail.com/

Bilal Yazıcıoğlu (2):
  nfc: nfcmrvl: free skb on nfcmrvl_usb_nci_send() errors
  nfc: nfcmrvl: drop tx_in_flight when URB submission fails

 drivers/nfc/nfcmrvl/usb.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

-- 
2.56.0

