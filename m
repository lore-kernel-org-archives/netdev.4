Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466530;
	b=QzQs/TeuyHnVUU7izG3zT8VnZkNdO0UIMPhHeqqwvCR2rju4D6AVtFMirHP2Pu0+8EoK
	 KQtN1txKooNEVr9s/b4sDFJhcMTj8JMcFoozkLpfO2VASWC0hE+9zh2qEE3IFS9zDqU8i
	 YqrHTnYqjhj1XLSUO5SCHnWglBgGZEYjKLCHP7PZoY82LC5gxkGCyS8yylQuwo1GAk/ut
	 3JYsUBZL8QKCKZ3KJ+av5JC5wv0I2VpKOArl4hMKeWd1oDMlhsnyCZXRMp6gsG4qa5O3E
	 z59dChdJOQqejQftILuwSBc6/VyFRfBO4rCtF9vu4U+kaiqBQ0nuIVI1/cPeWfDve6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rvE1mTi7HpZlSAt9QBAMt2sIum5Qz1kUIVsgQ2hOtx8=;
	b=Eu0y59bduuCbdCs3eSK1MGPuKI0xGqWeb47KS86ExldPRkkq1pof8cioZkeTgbsrEM8D
	 YbBA+Jsoyn0gQ1nbOPHqNiiKziKqfnpy4iZ7IkLpzJVjmmvgdGN6jB9jXxMyyHi9wiNia
	 6uw0Kzj2WUU/A5l/TkKup+5tE/himhBSB+8R5HFqy8fdUSBGrb8Jn0hF9Rz7MEF54Pl4X
	 NlPI0jRqal9l/SBB42l/EN4ls6PR44nFLhLDr4yPzkJ/tU30ebGP5BJrSfUfxVFdQPWp1
	 SHX6hTxfOQ8bwWHUygPCAOBuTs9lacqfPRJmgyqVL28MJzteUmDfTOueIh971Gzr4aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=EYFaH2A6;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63916606A320
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63916606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=EYFaH2A6
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b546061d58so367488c88.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:15:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797466529; x=1798071329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rvE1mTi7HpZlSAt9QBAMt2sIum5Qz1kUIVsgQ2hOtx8=;
        b=EYFaH2A6htCqDkvQang3Om/jzppvMfjPOUSsF5rGZQ4rmJd/kc4/B7MGvL/9nj3W5c
         E43CtMrnbhHDyUKJF8UDszQqupkiDMwDc+GQHyY0g1cZ2mNCk6HI8s2kI2sRWHy+FD3a
         2ssnJdAbuCmOCEMCSlGji9kkj3f/hSCUfb4lJuLAM+cPdJZVcrt/Q2P/6mMzh+f8t2ne
         vKTF/cw0xHgqi7Nwl85b9GWWSuZN+X5iX34plRSuuP/+KkC9uJWj67t7OQKCl2knt4b8
         Xn1gzJ2tBVLJTnUy1ySDP0LeXOCeBV89CCAGgUSYk0W9aqlQExLy+mOSup5Un7vz4Osa
         i0Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466529; x=1798071329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rvE1mTi7HpZlSAt9QBAMt2sIum5Qz1kUIVsgQ2hOtx8=;
        b=rlSPr9XxeNu5vPq5/QpmBPviD372tkFuTl2mvlzTifK9SFkV7Bak7xzfqYSN76wa3W
         4MhDHQZRmF7A2RPiuloFFH808D+Y9lLCxu5E+hkCC/ysUnwfkyNH1/KAR1B9LF1bvFH9
         NPiDO5jwtv9JlSW2swnsMSE3RiKghoD2ZslUigteUWIUgjlpEt7qDUhLTWiXJ6jr8m+f
         /x4DJA47CoXDhwgNmQ35nNfI49LR5STbBtabNLSCCpv4nwHAE1wrhp+QCKD0s86TR9ei
         0OXoS1NNsgPOkfB3JIEfEQeTYGM1cQ5AuZ7xYaIMWnkva32vWUVTv0xGVQ9PTGb6Sqzs
         gZOw==
X-Forwarded-Encrypted: i=1; AL+hErHBYQLgcRBZdhZALQHeX7ueVaX6t5CIrfyisNQlJ6711BwbeRGvqE7nqQ+9npZZLmS0x+oiAA4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZQN+JZucWGCPPJtLq1glU2GkcHgKkZJMa51FplmAiutbHpn+9
	JR/tItOY7GBfClGlMS3yGn7M55u8oZ+oap48s6h7Rcr7akiiZuv7Yp+Uja9eOCN29Y04
X-Gm-Gg: AZFdTZfknQbAmtsDIPHhgk+Cx88Q+DiLs2udKCRsdAVdfTw0GiRnSw9+capwopAc/kY
	8+NrhK237q6Ebr0ML8elnhka3Y6ydX19O9qSu1Ucwh+fl0QuEIdY3lxl8E1WCTrZ0A7LXGF16gL
	TxztY6eGPj+OIILMgE505/lwtUDf60wc5tHvPnKFDOdjkXGw9VUknR6KD2O8QlEUvh8pSjsO3FC
	ZqzOO9ppJbMZSZHN98RMVzB0zYVQPJ25A1OaHPEe/sX/gWLA8nQ4YpHq8ZTGfaFqjZSLiZt2hJC
	/Plz4/QlIWvDWluhqOs2Km1C4SgFdP12eu1O1LwSBIOJtIRpy0v3g9vjr3Np7/aqjqvnPjL7Clg
	IR/1qzT9EzIaiYLq3cl2q1bnG94cUbMojkVKUN43G/j1rpi/8eJ80lonLVnThjILJ9FdW4GRiBM
	Fp0y/RHbzqM/x0DBiz7tBs9EkNd/lvihpdRa6VnLIisDzIknLp0ChvPvxFJz65RRfgcCIajKb1h
	HujWOT6iba3ml6W3ag5UuG0dU2vMThis50TBwRQ91XHBU5G8CzC9oG/lohHjFonzdYZGSMgoGLh
	HMpTZLnGdLJafKXHHnEbuaHKZIR0i/3sbr5Z2/Ophhy/PkwoVfJOSp843/2UtDKjB5Nskm++1QN
	QgwcB01m0f1bptXSyis77chAeWX58UpmxFm8V4lhKNH434Fc/VE2IIdSZoxq6ogYNP2Yl0rwpDM
	Kc9VseIjXq2T1//ahOen1He69vDbGJaQBD
X-Received: by 2002:a05:701a:815c:20b0:1b9:5994:2faa with SMTP id a92af1059eb24-1bc0c201bd0mr17859c88.27.1797466529445;
        Wed, 16 Dec 2026 16:15:29 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm13819299c88.6.2026.12.16.16.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:15:29 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: sgarzare@redhat.com
Cc: bobbyeshleman@meta.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	arseny.krasnov@kaspersky.com,
	yudai@ikotaslabs.com,
	satoki@ikotaslabs.com,
	leonardi@redhat.com,
	niuxuewei.nxw@antgroup.com
Subject: [PATCH net v3 1/3] vsock: avoid narrowing the receive queue length to int
Date: Thu, 17 Dec 2026 09:13:28 +0900
Message-ID: <20261217001330.2669971-2-ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217001330.2669971-1-ryosuke@ikotaslabs.com>
References: <20261217001330.2669971-1-ryosuke@ikotaslabs.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Virtio stream sockets can queue more than INT_MAX bytes.
vsock_connectible_has_data() returns an s64, but
vsock_connectible_wait_data() returns the count as an int. A positive
count can therefore become negative, which both callers interpret as an
error.

On hardened-v1-7.2-rc5 with 2,147,549,184 bytes queued, a one-byte
MSG_PEEK returned -2147418112 before this change and 1 after it.

Neither caller needs the byte count. Return 1 when data is available and
preserve the existing zero and -ENOMEM cases.

Found in an LLM-assisted review of the vsock code for kernelCTF.

Fixes: b3f7fd54881b ("af_vsock: separate wait data loop")
Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
 net/vmw_vsock/af_vsock.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 782bcb2eb956..360e1c3d4fae 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -2480,7 +2480,7 @@ static int vsock_connectible_wait_data(struct sock *sk,
 	if (data < 0)
 		return -ENOMEM;
 
-	return data;
+	return data > 0;
 }
 
 static int __vsock_stream_recvmsg(struct sock *sk, struct msghdr *msg,
