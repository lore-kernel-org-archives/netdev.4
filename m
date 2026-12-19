Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797657053;
	b=bc87wqlDGerOb5jn58/5x4gIRoaghGcHl6v6yuQjMThxw2PCFb6T+I+Q+EqO4RC10F12
	 I51vo6o4k+fTJXa5H1HPjIeC02gV2IbOr6uL0W4/L56IML+mCTb7S46fWY6sWQA8Z1F48
	 n/wEpQb5vFQCXz1ItZyhOrDsOl2pXDE+gI/jVmw45lO9655ChW2nYjr6MlXLc17z5B1e5
	 /Jlh0JkZ2LQBva2IahaX4Ervlo30jelSLzPBT1Iwy2d9NQzCxZX8m5lVZ525xRyjs8WMF
	 +s4XNZiZpegw0T3ko2RzzwwfAXrXOv6gONsJA20e2Jv/VrXKubDn6BrQJSIO+L9syCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AW+qQSAbN3HZcEJSLaLId7wAStPIwKsublc761Yj+i4=;
	b=Ivw5Mb5AwgPxkDGVUsxNzibITL1XK9HGk4KS8nJTgq3Mioc6hAKkAnZ+MvPJMw5L3xv+
	 SWuqVAN7DrOubm7xKDu87cgIVoDOj4xBvDpIFg01bLYN0jzmMu8ZvQB2nBGYC54KFNQba
	 waM4WFZIvZ+LBRpbWrOHXYxqQiopAJZ2K0+3PhhL+KCIhgTR4jn9s6WE/qQNCEboT9o1Y
	 zXZOMIbWq2PoOtccK20sHzZgUfAkTz8cwdx8vWEaj42dPwCRGZTSwvhAIrRGgKtO6bQ5i
	 a1m50uN6sfbacQ86fH7Y8NwKxTATs+PzeS2y87RirBWnbmElJUXfptcoCBTlpGTwQDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=ndjEP8Ts;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EAE8606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 05:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EAE8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=ndjEP8Ts
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so1984143a12.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 21:10:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797657052; x=1798261852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AW+qQSAbN3HZcEJSLaLId7wAStPIwKsublc761Yj+i4=;
        b=ndjEP8TsjogGsRvZlfszIptjAbnok0hZ7T/0QY3Sy8ET/96BCPDFqAowM/6twaUnmh
         B6/4qTwtBrrIqznihKRTPSUZ685rfWwRQTqRpyxvShoNk7k+B+BUWnfMJqiJcK903gRD
         Y3e9ablyihzfZsWMJCnf/DVpfooA27qA1DGIma+83bCX8X/8SIJrisTYH8O1Q+xuId0E
         k5TA+Yd7jTxX9LaTv3teynG6/DDudd2r7MfIbqPGUah9farT98Rvj0eukoN81N5FocYl
         yK9Stcczjqhkc3FSly3nEV++Cp7zj+m4wOya6QMrmh6Gj6KgyvsSQd6khDdWhfPzvdVZ
         h9YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657052; x=1798261852;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AW+qQSAbN3HZcEJSLaLId7wAStPIwKsublc761Yj+i4=;
        b=YhqpSEztSmxO8Jt4jsA4o8TA5bdVXec+8de3+Jc7JW3c6xwwbjZbSYlqrZ8mXAjJpf
         D5s+BJQL0KDGfGXa/769oVPgsGOMUWSFQt3LXAuPOAKF0q5QzTSEw5IVp1JQBJUC0RSo
         74cGImqWDvJty+VJgytMQ1QdI3JkzR8UaTVDVfLk7FKnKp/VUnVK88t66x0qNmjxDtel
         IarJcw7pLbmwt9HHqGc7OkrImc3SCXj9aok+FK5xFpr36Xpsq1U9YjAxzCenfJEPDGGU
         ebK7BPRiMVZqJLPSJvU/I5z82ZPtguFQ7g2Dg27zdn45xl8MY9G4v/IeAPUqL3uL4xBW
         AoOw==
X-Forwarded-Encrypted: i=1; AL+hErG+qdFIbPGlkZNXL4A7LtcCt5De8uugKpTssEBveUufexxP9NHtJq63+LoGRtwd0C5mKuZzl9w=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0cpcdJmJql8p7GINukOsXDtCwflmblHTbLVEfskM6LNDuShX1
	8g6M28lzXaqqalIh1OBbuj7h94Idn9Ia2l/7pijBbFgpTbagvxypXWJhQeE5SPNIqYfJ
X-Gm-Gg: AZFdTZegCyq42qM75jDvFw+myC9Kh3RKVuMU+0YoDyNV8efS4K1eCPAdz+xC1paxHP9
	TB5tffQiK3EItTivlOt3O11RNWMNgi0fQUy8wuRp7OE0cD8Js1M1qnBUuk6XagHCoO4mmaAhPmy
	PFMVj7xlfXnbxDFugtEAmVubMwjpEGPx3r/mqNoPnN10cg5uajQqU2zqkpoIUZtMzzR2Xzc6+eT
	zVvuwyXMBjniwVQ+NrsxsmPrPzA1/iOLktrq2GBOwE7DuFZuHHvlYZ17xVcfoj+a3NBXaFy7WH6
	aquPHqpPN/6NBUq7PhmEe5P6otHtsj6FKUs8SLD0rvBSvPw/o8+RgaMuhfsUF1FeSQMKcsMkPMZ
	zSKfhK5Ai8MowWlneAU60Ch19QUeGpOELOnSLt/JQy2mM2t8/egXxcYtklZAr3gMMXqfpdzU/CN
	Y4ASxsstykBRrqQkYgEamyR1U1FeODXk9OAfKZKxnef8+aIraTNz42jGm39OG+qLMD2pw00rqxT
	BN9a5532tYgJPZ+WlXCJKaebPO5YAsiqqlXMINgUBO88dgcxY+KAsX8qM//65eWxowRQC4tl4T3
	32r5xVkoxR0BHFktV9cp9I5lFd/zLETd87airdNeexIBkVYs/dbS/NDZFtPky0VktMDGLOkC6EG
	2k0zk9APRKyUo5330xYEcDDrgE+qvdJlfxGedSTumF5wHUZ0PLXkPkiB1yWuaZC4Ib+UgC3ik1s
	Q+rGIzteZxlg6Im1mVN0JbBpUBUdrgeDET
X-Received: by 2002:a17:90a:1648:b0:3b9:b6a9:32dd with SMTP id 98e67ed59e1d1-3b9b6a93317mr399525a91.10.1797657052385;
        Fri, 18 Dec 2026 21:10:52 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd248besm1121897a91.2.2026.12.18.21.10.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:10:52 -0800 (PST)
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
Subject: [PATCH net v4 2/3] vsock: clamp SIOCINQ count to INT_MAX
Date: Sat, 19 Dec 2026 14:08:54 +0900
Message-ID: <20261219050855.188253-3-ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219050855.188253-1-ryosuke@ikotaslabs.com>
References: <20261219050855.188253-1-ryosuke@ikotaslabs.com>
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

SIOCINQ writes the queued byte count to a userspace int, but a virtio
stream socket can queue more than INT_MAX bytes. In vsock_do_ioctl(),
the s64 count can already be truncated when stored in ssize_t on 32-bit
systems. Even on 64-bit systems, copying the count to an int can produce
a negative value.

With INT_MAX + 2 bytes queued on an unmodified x86-64 kernel, the ioctl
returned 0 but wrote -2147483647.

Keep the count as an s64 and clamp it to INT_MAX at the userspace
boundary. Preserve errors and leave the allowed socket buffer sizes
unchanged. With the clamp, the same ioctl returns 0 and writes INT_MAX.

The Sashiko AI review agent found this issue during review of the
SOCK_STREAM receive fix.

Fixes: f7c722659275 ("vsock: Add support for SIOCINQ ioctl")
Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
 net/vmw_vsock/af_vsock.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 360e1c3d4fae..f53f58b6f1dc 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -1591,7 +1591,7 @@ static int vsock_do_ioctl(struct socket *sock, unsigned int cmd,
 
 	switch (cmd) {
 	case SIOCINQ: {
-		ssize_t n_bytes;
+		s64 n_bytes;
 
 		if (!vsk->transport) {
 			ret = -EOPNOTSUPP;
@@ -1609,7 +1609,7 @@ static int vsock_do_ioctl(struct socket *sock, unsigned int cmd,
 			ret = n_bytes;
 			break;
 		}
-		ret = put_user(n_bytes, arg);
+		ret = put_user(min_t(s64, n_bytes, INT_MAX), arg);
 		break;
 	}
 	case SIOCOUTQ: {
