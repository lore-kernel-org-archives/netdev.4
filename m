Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447388;
	b=QqrEkONEB40D04NKewfa8aOLgfoglpuQ8ljHhK/CZXNpiNJ9b3DdytSvQ9/UuXXrVNCl
	 eev6ETFTux4k+3jo1FR4eVJxUDAKo0MWBV3FSSz6R6Sy7TMiBJ7W3a8a4XCyhhhczYd2T
	 xGqCUiDzr/KVNwW7wktFC/u/QFXcyzcbQOLSp0dFPN1QYlrW+uGihsN+Y8aADsNipH1YV
	 tZV3B+4/KMnQ387Dv1dVvnixXsoDgeOoFbb+xnEtPgYZPqg+bKv7QCv8oMvMT2S+HnMD+
	 kYL1pnX6bzEZ6PfzkMLb24MgaaOrZkudKZnNnGjYTphFL1Q0oBjKVvkjkt/Sr4SDdKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i071VLTyGVur6Dyj8TAR6QkZr81wS/ZNj15Wg24ESpg=;
	b=zWoY1HNS1xaClZwRqga+O0KfRYBOzLHIrnz9ZhJh7xmgbAGDSaySf79wKs8g+PoneAEL
	 18IdV0GdzDYFYPyURgYfMpLv98hOiThhXrDZpEF1JPfJIs0nvDfxEcUFg0p2cmzbbnG+k
	 iJ3zqxddWOeIpZCRDv3XLseTRLuAcBM+hhTVoSNsfx8Rr20llvRamRoruZMiR+SJzirxD
	 cOQnTrtXL4BhEBdDkIK7SgE+ePW8XPvkp7b97LLXkcQHqTug+PRA+H1Fe3vJmBbUTu3e2
	 o5oxLJEhzq7gcpc94axgBR2tW+LBCVDSlYcb7Fxe/7itCy69f5TUyDkJsk9IlxeZbSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=GCoYeIHH;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8DE606A322
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A8DE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=GCoYeIHH
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04bea9a93so20757225ad.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:56:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797447387; x=1798052187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=i071VLTyGVur6Dyj8TAR6QkZr81wS/ZNj15Wg24ESpg=;
        b=GCoYeIHH1eybhmBF3BiWiw5ZEsWE71hMnQZ6w/T1sUojfV6y+oNu6rXscKd23Gbfdt
         tLHELlwLt6NA7t+z2urFGnaHp/YWqjN41ry8SV+nuKRGafBYfJNn293Df9XBsLW98Ens
         pfz6lTIc6YVu7rXXvLEHzzKizjeQ8ZxL8HGsyEL/h9ggQ9L2L5sgheX6QQmo6u8+oYgw
         Y+o8e7eda0hEwKiriN9HtpZ1rWv7cHxAVWORdukG7C2co5BLfyi1TbXjnJzIHuaheUIg
         5IJd7RmcIWCM0ZxksTWQnSzwsNHbtqoY4DklJxeboRKpfALE+DyjeOltXsXSBlj9MnoV
         svlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447387; x=1798052187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=i071VLTyGVur6Dyj8TAR6QkZr81wS/ZNj15Wg24ESpg=;
        b=b/f9Vz7peRWETN0HVjXq9RLVvuaC5R1+3HCpgR+QUvrMVEb1zHVNWMWHYKHwYyTbyt
         nU1SuD1Lz9mtipLmquM+UKisyjTYj3SqmK8KYnjjtFHpivSJ8ruSo31VzqP2EOk2PQh5
         sSzW80dz1UVNPu3HUfYCivG/WZsHnu3dAx/z6Vm0aOUR43p3SQbFpHI3/90JHXYDMd0o
         b64s/Hz7sjDj9rJyODS9bve3qlswVhQhxG5+4lAM/t5SUkNFEUKa0eL5Sk2LCHh4AimV
         G3gjR51wnyr43wyPUWzo8UDl8gMuffdoLlAJEbMg4m2CMQXh9dCJ4XXHp/elBZ4Ginvs
         1K2Q==
X-Forwarded-Encrypted: i=1; AL+hErGQye4krdxQ9RFUafwcIMuuUlwTkZv88u16G5pVSAc8xa2RwCS39+gL275NMKZheLEnff5zHl8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1m+O90aDP1dYmOILtl7uDqfICDyc/EohMpuzn9AV8Xh3ufl2m
	jIWoUcEWDg9g+sgFdZOp0sDxYAoFcE9QtltjFnNl4bqIB2YNeWqr0yelkKZllHSAFE8=
X-Gm-Gg: AZFdTZcNtZ7N3OwDRCBv+Gr53gJF5+NT4bNoB8fx82gBCMZ5kt9RB9Fs4JI6DnRaVMV
	L/jSxVriu+B9NFv6n7+yk8S3uTljKD7+Q7CnA8s4uMqm3raaPWai95I/FZLKrCJufbganjP0w6p
	3D5qjYQydznO5TL9ATvwMQSEp5YccdxZ8tFfd0tDeg3iWcaG09jNqeZAuEDJnvW0cYbqND+uZSo
	G/Z0eewm//J/ARM3jib99muQgufGYkiBZ2Ca3aCKsCxU1cXuagTSdGlWcPZAXtmhC7rYnuBGKwd
	/Dyjk+xszLPs5nAR4Wmpwo61I0CzPhs3o6BNPUDzVp11PunG7LdeHsqks1RHwVCiq/btxR+8EuV
	HinAJAsTzOBjTWP68ExEehMHIaEqzk/gVhqpMHxg5ZWy7KBSFkZOkmxoZrfUonApMwu1yK7NfGB
	omJDXkk4dE7/UZsKsK2CGzszh+uPohmFJvNF9kP4dJXOE5K8FgY/5UZaNCkQlKHktH9P3ixDvSI
	ctlBbJHPsXhYe8Am/v2EZpy9rXajMue3be3NDN/MlfXahA96BABr1cXKSUlWXvvvq+yMJwB6rDB
	FXEyDEr8AxVUFn2Q1Y2utfJ7qWCqVIHx6p5ZbX6sA6UC7QxX/z08LhDDgt9vRJQlf69wHXXUh1D
	MScPpcQ35PWz6OiRc7fvGU+0oFAYrhAiP3WE=
X-Received: by 2002:a17:902:ebc5:b0:2e9:660a:7944 with SMTP id d9443c01a7336-2f5212c7474mr36471305ad.58.1797447387523;
        Wed, 16 Dec 2026 10:56:27 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm53914515ad.39.2026.12.16.10.56.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:56:27 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: gsmecher@t0.technology,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH bpf 1/9] xdp: free the frame copy when redirecting an XSK zero-copy buff fails
Date: Wed, 16 Dec 2026 10:56:14 -0800
Message-ID: <20261216185622.5655-2-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216185622.5655-1-gsmecher@t0.technology>
References: <20261216185622.5655-1-gsmecher@t0.technology>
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

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If the redirect then fails, e.g. because the
packet exceeds the target's MTU, nothing frees the copy: the driver only
knows about the original buff.

Free it in xdp_do_redirect().

Tested on ice (E810) and mlx5 (ConnectX-5) by redirecting to a veth that
does not support ndo_xdp_xmit: each packet leaked a page before, and
none do now.

Fixes: e624d4ed4aa8 ("xdp: Extend xdp_redirect_map with broadcast support")
Fixes: d53ad5d8b218 ("xdp: Move conversion to xdp_frame out of map functions")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 net/core/filter.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index 4e1e1b71049c..ffcf41283d46 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -4784,12 +4784,25 @@ int xdp_do_redirect(struct net_device *dev, struct xdp_buff *xdp,
 {
 	struct bpf_redirect_info *ri = bpf_net_ctx_get_ri();
 	enum bpf_map_type map_type = ri->map_type;
+	struct xdp_frame *xdpf;
+	bool zc;
+	int err;
 
 	if (map_type == BPF_MAP_TYPE_XSKMAP)
 		return __xdp_do_redirect_xsk(ri, dev, xdp, xdp_prog);
 
-	return __xdp_do_redirect_frame(ri, dev, xdp_convert_buff_to_frame(xdp),
-				       xdp_prog);
+	zc = xdp->rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL;
+	xdpf = xdp_convert_buff_to_frame(xdp);
+	err = __xdp_do_redirect_frame(ri, dev, xdpf, xdp_prog);
+
+	/* A frame converted from an XSK buff is a copy in a page of its own,
+	 * and the XSK buff has already been released, so the caller cannot
+	 * free it on error.
+	 */
+	if (unlikely(err) && zc && xdpf)
+		xdp_return_frame(xdpf);
+
+	return err;
 }
 EXPORT_SYMBOL_GPL(xdp_do_redirect);
 
-- 
2.47.3

