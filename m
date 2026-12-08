Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712782;
	b=yJEvOHHko9PkT6XZNqHuSkq5RhGhnCncDw/IPHzowk2xE/RZOIOT4AZp0GzlAE3aJ8TM
	 BS6Ku0PV8M8GezXzMKSqsLcl2N9sKNtYZAtaKP2ctCLCcaEm6MtFq1c4/BTVNI8/FBH/y
	 5L7VkzVOhW0nvzH22Bje3VkpgwD/+8l44HTu4ME3LUocJOk0wIeKTIcVTX4Udt7vdoXQ3
	 u1Tf+eYMbqJjDbmQmaeQvn3BstfNtdQ0do1BLtbVRvlsrgEhmpLGLgRPNwRcSQo9JeEfI
	 a3ryfFXISKtdaeBkVYXNsQEr9IiqHsaAUaQNF9jIpABx0lPCIR+vHJiKYUSMXEtrXKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=udV5jMn3pDFERgylZz0xYe2D+cU9t3SH9+NdRIVwILc=;
	b=HTd4fqfeDNk0PpzowVnf1AmFM6XeX07eJcVu6bLxytmTU1diMCiGNuOQst/xlXdG9rPa
	 lS8/Hb49wJOPjwcPNMtgprVwy6kbV5TOfF2oOmxR8RgchdbBhV9bTRsnSlr5s+pIPOBkL
	 w05beigXlsl4K1Sf2sXDpcCJDUHt4CtAXB4gCBeWSzs3S8s0DRAWnkkw/c9QmrThcAPoa
	 f+k8GKYDNLQSJUNbbSwGOIba0MIyMlgDiH8s2mAku3uZ6qA4FxF702sCQ9VwW3ZFcRx56
	 TJ6Y8SFE9R/EkAfTzDvWtu+vp41uq/3KjJ0+FOdfJhFMSr8pxtswL+Pzj+CBNn0Z90A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IXHRaonb;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E7EE606A32F
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 06:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E7EE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IXHRaonb
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso2201980c88.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 22:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796712781; x=1797317581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=udV5jMn3pDFERgylZz0xYe2D+cU9t3SH9+NdRIVwILc=;
        b=IXHRaonbJlXH0gsRqGf8wHd6I/iGMfUZtcp4bT5s1Zv/CsqwtTKzUmp/ymvIfBGGHO
         m2i5rZ3OshmbeRS5UE96cP87apwlRCLt76X4LydC1vQxT6UnWhIR7VBypnPUfil12qmb
         GSByDLl6f80IOBJuP/y74YIC2xnqA2eH5yMsvgJVuHzpGXjWot41WR2zLkFlyh1WJel8
         /N0ll7p4B2V9zHpZyWY83L6GTl6lXwK7BT9HT1YehJngp5CIV+EUhak2NQKBQV0ou1nq
         lp0oqAdnYIWE+R7mQjHWxOOkRFO4KH8EW5aZJ7rHrFzFG5tbCw2mYi8X6i5YzsIwrk9d
         /Ygg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796712781; x=1797317581;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=udV5jMn3pDFERgylZz0xYe2D+cU9t3SH9+NdRIVwILc=;
        b=wBayizWjuq//jTrt8GSHj8XiVW0O+5ypok6OIYccPZcjm9ZYk8D52vbH4rCZ65QLqn
         o3bFr3OZOg4JmUcknAq7RLdBRcsHt0GPIb/9g5r09y8qX+BJ1tALl+qgYBqO2bE15hK+
         tx8IixH5b9OgKbw7bCziT2TgLokhAyTPJW/NHPxBzObWJOW+f5VqrKkfe92o/3irKhhk
         LSE0+1SWi/GKXvaOxfd5qjf8z4N61Bd6juxU1PLaEhXVJ29bD4sgl895MkQr0f6biiE9
         Gb2V2EXeIaZg8NrJ3l+eXAUTH1DJOSi7AFVqctjfZ4gq6vQVcxoggIK/vHfY8zkXZ+NJ
         bbuA==
X-Forwarded-Encrypted: i=1; AL+hErEgbaeN9IRP0upWq6W76rrQv8PW1tk0gs+5LtCtq9VoXcVcr0lNRhPZ+7WsgS9UsIZ5rz1JOeo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1vBqwm2th1Y5yrRwRno4zdm/8qfA8V55dprfDIrY8Xr+ffqci
	KsCP3OjZgzhWPk+iDw+5TRiz8UVYc5pznqrUaClLcmaTWHCk3dSNcj5u
X-Gm-Gg: AZFdTZc25kOs1g+fNcThXMkqbBvU+Jlmne3WVDAaFK4rXOyJoMaZuh6CIoFld6aHcGb
	/Yi7Yp3SvqL4mgqc4nOfF7j3yU7MwcVQc/1ha0QGT83D0VcRG8RuRUb+ygpRu7JE9U3Ai9rnkjS
	2aZrCdmgaRFDUDKOj/WiW0x/ZNxOvhKGXwbK9vi82ln/q6ZsqO5sAbN2r5o7u3sl9DmYsnSb/o5
	wz/yBJy/CFyHLJfWpdXLbwC6hbah46kYt9yqKiVHnkqXTM1vrKxfv4poKe4Qfzs/DBwCKYVol2V
	u89LrsmEOUl6mkGPoDXqPDkqc+tBh0vUSQP0c775puSHW2zdqV7qzpUQmdywTxrjAHHEgkMukDB
	PGrMeIka18agLKg0TPTXcTvzDbqpegiI7/IofzdqGxPzW59cPW3hvJRKIfhg2gcXJNB6rSLezVM
	TGpQ4TZt13Hap4DHAOK2QILPtg8xF/soZTaj351yZrmWKSmbGLqxoGmkXGCOcqhpBXj7XAN+fjs
	uYOfYbTx5W5pqjre7Hp9E43IqTUCPcPXksIBj+gIVXPXpmiPDtSDthuRHNF33obVKHtbrhMiplV
	OuyvHL7VRn/jg89qVNQR5q0KgNzTNQPPg5QRybjuwKf4uZfCqt40t7dqZ8uNNFtGNIsK0hv5Mg=
	=
X-Received: by 2002:a05:693c:60c6:b0:387:30df:333 with SMTP id 5a478bee46e88-387521697bdmr13668693eec.11.1796712781089;
        Mon, 07 Dec 2026 22:53:01 -0800 (PST)
Received: from localhost.localdomain ([123.215.20.10])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm5251336eec.10.2026.12.07.22.52.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 22:53:00 -0800 (PST)
From: Jiwoong Wi <dwdnlzj@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	bobtobabz@gmail.com
Subject: [PATCH] SUNRPC: discard RPCSEC_GSS reply placeholders on RPC errors
Date: Tue,  8 Dec 2026 15:52:51 +0900
Message-ID: <20261208065251.39230-1-dwdnlzj@gmail.com>
X-Mailer: git-send-email 2.50.1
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

RPCSEC_GSS DATA replies using integrity or privacy reserve two words
after accept_stat for the wrapped body length and sequence number. On
an accepted RPC error, svcauth_gss_prepare_to_wrap() skips wrapping,
but those words remain in the reply. A client with a valid GSS context
can receive eight bytes of stale reply-page data after the error.
Moving accept_stat into the authentication methods removed the old GSS
truncation, and the later rejection fix put early errors on this path.

Truncate accepted error replies immediately after accept_stat. Do so
before encoding the version range for RPC_PROG_MISMATCH so the required
two words remain in that response.

On nfsd-testing 02b8b9287718, an x86-64 kernel built with GCC 13.3
and booted under QEMU. With a fixed RPCSEC_GSS context, 400 integrity
requests for an unknown program returned 60-byte replies, including
eight trailing bytes, before the patch and 52-byte replies after it.
An integrity-protected version-mismatch reply retained the required
supported-version range.

With a local Kerberos KDC and gssproxy, RPCSEC_GSS INIT established a
context. A privacy request for an unknown program returned 60 bytes
before the patch and 52 bytes after it. An NFSv4.1 sec=krb5p mount and
read succeeded on both kernels.

The vulnerability research and validation were conducted by members of
the Tobabz team as part of the Best of the Best 15th program.

Fixes: 4bcf0343e8a6 ("SUNRPC: Set rq_accept_statp inside ->accept methods")
Fixes: 29cd2927fb91 ("SUNRPC: Fix encoding of accepted but unsuccessful RPC replies")
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoong Wi <dwdnlzj@gmail.com>
---
 net/sunrpc/svc.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/net/sunrpc/svc.c b/net/sunrpc/svc.c
index 48518c3f11..73bafe4186 100644
--- a/net/sunrpc/svc.c
+++ b/net/sunrpc/svc.c
@@ -1504,6 +1504,16 @@ void svc_stat_free_counts(struct svc_stat *statp)
 }
 EXPORT_SYMBOL_GPL(svc_stat_free_counts);
 
+static void svc_truncate_reply_to_accept_stat(struct svc_rqst *rqstp)
+{
+	struct xdr_stream *xdr = &rqstp->rq_res_stream;
+	size_t len = (u8 *)(rqstp->rq_accept_statp + 1) -
+		     (u8 *)rqstp->rq_res.head[0].iov_base;
+
+	/* Discard the unused RPCSEC_GSS body words on error replies. */
+	xdr_truncate_encode(xdr, len);
+}
+
 /*
  * Common routine for processing the RPC request.
  */
@@ -1516,7 +1526,6 @@ svc_process_common(struct svc_rqst *rqstp)
 	struct svc_serv		*serv = rqstp->rq_server;
 	struct svc_process_info process;
 	enum svc_auth_status	auth_res;
-	unsigned int		aoffset;
 	int			pr, rc;
 	__be32			*p;
 
@@ -1603,8 +1612,6 @@ svc_process_common(struct svc_rqst *rqstp)
 		serv->sv_stats->rpccnt++;
 	trace_svc_process(rqstp, progp->pg_name);
 
-	aoffset = xdr_stream_pos(xdr);
-
 	/* un-reserve some of the out-queue now that we have a
 	 * better idea of reply size
 	 */
@@ -1621,7 +1628,7 @@ svc_process_common(struct svc_rqst *rqstp)
 		goto err_bad_auth;
 
 	if (*rqstp->rq_accept_statp != rpc_success)
-		xdr_truncate_encode(xdr, aoffset);
+		svc_truncate_reply_to_accept_stat(rqstp);
 
 	if (procp->pc_encode == NULL)
 		goto dropit;
@@ -1676,6 +1683,7 @@ svc_process_common(struct svc_rqst *rqstp)
 	if (serv->sv_stats)
 		serv->sv_stats->rpcbadfmt++;
 	*rqstp->rq_accept_statp = rpc_prog_unavail;
+	svc_truncate_reply_to_accept_stat(rqstp);
 	goto sendit;
 
 err_bad_vers:
@@ -1685,11 +1693,8 @@ svc_process_common(struct svc_rqst *rqstp)
 	if (serv->sv_stats)
 		serv->sv_stats->rpcbadfmt++;
 	*rqstp->rq_accept_statp = rpc_prog_mismatch;
+	svc_truncate_reply_to_accept_stat(rqstp);
 
-	/*
-	 * svc_authenticate() has already added the verifier and
-	 * advanced the stream just past rq_accept_statp.
-	 */
 	xdr_stream_encode_u32(xdr, process.mismatch.lovers);
 	xdr_stream_encode_u32(xdr, process.mismatch.hivers);
 	goto sendit;
@@ -1700,6 +1705,7 @@ svc_process_common(struct svc_rqst *rqstp)
 	if (serv->sv_stats)
 		serv->sv_stats->rpcbadfmt++;
 	*rqstp->rq_accept_statp = rpc_proc_unavail;
+	svc_truncate_reply_to_accept_stat(rqstp);
 	goto sendit;
 }
 

base-commit: 02b8b9287718caa4586b0919d8b95ad86e17fb21
-- 
2.50.1 (Apple Git-155)

