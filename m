Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182577;
	b=s4xTvrJ2qrOsrpupxpe89lUi2ZjgHYOkbMwA6Di0nT5K96FHV0sPyjm9XGV415FLnbK8
	 W+I1zJr5RaH9SP99R3vnhiDN2sesH9cjFQD/dL8XBn4RRws5pJ6IcVm3FqHAhS3ITWhEY
	 gZZrU7+MLJlJXLKB+mbfMj4fbfDUzQxvsShpScSmxsIKou7UneLZVB/Qe7zllhHyYZO/K
	 pSl5XS3MeoMksfM1XR/S3ZHbqCSb01JatLH6ACFp1zQ9v7Ukw8FJosGQIUXT9ZFtX/u4q
	 kv4Xkq5wcifwtmvXzcrTwBH70jHpJdkJ1IZJHWW+gkJPXnDWqBK/4ljRLRHyJycYqVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=RyQe8rB71aPJOBGe27vi/IoFyn9nxQqHKuP5lUt+ti0=;
	b=xelz1jJ/2I46fJahLYBF0YkmcLDdnr9upHwJxv90L+D64sw+c81gNGlDCL2JIX2eEmCS
	 Xci9EvWi/YyjNdEgO4AjNEVfK5NQ34uFVznCsCrh4jq7z4WFvRfRVaaxag7lmXhZIopJz
	 dzWAj6IcbuqyuLntj5qJsGm72rb5kbLcRO4/Erh9ebCD37p/T9cOpVgqtQVP/DMMAYkRm
	 TLH9kT1CQxHsghn94dBxGqf8PMnwZwp4WI20QnsP9WSI92ZxU/Bz+fkANGE/32juJRHC3
	 WB+Vm//0H+xQjfZkbM8Sbcyh3G+gF6c6Ea0npnBByP3mxRbvHd178/hCHTl61zUQg9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--yuxiaozhang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CV0iGv+N;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6378C606A680
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 03:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6378C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--yuxiaozhang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CV0iGv+N
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b59be340dbso3947449c88.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 19:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796182572; x=1796787372; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RyQe8rB71aPJOBGe27vi/IoFyn9nxQqHKuP5lUt+ti0=;
        b=CV0iGv+NvU8s1jaZ0Oow/7KT6Ge2ZQvXo9eHjr2GAQxVJ+4oC9zu4PRh6pqeqiUGEd
         K2IGvw6IFL5mTeIY380PGyCuTxRFBC9UZFPgKCKm9cIuSXHvT+cCm76uvIikOjd4QrsW
         lYVAYkxSiVbZRVkbvTEcsGBtQ/Ltdb15HPStmIj0mF+MNrl21gEhAN9GqZRmRgqNsh+E
         LQnbCiLyU4kwdr+kqpbdxU2YID1ZUeH7T1QNpVBpNxenlmc8WVi6tzonnwGTjPGOAtSZ
         0RgcmdGPxzmVsiOzbKtncFLDJvagEIMguujCncXly4h0p9/YngxTnbhDsfiuEkbLXJYP
         cHNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182572; x=1796787372;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RyQe8rB71aPJOBGe27vi/IoFyn9nxQqHKuP5lUt+ti0=;
        b=1z6qzzAAWfx5jGdpjw1jRqEKAVtVkX5Op0u+pAS1mZZjBQSz6tcIFIgipZS8ExeAwy
         AePmYpfj84mwKb873BNqB4Qb9ZWOr/3TtXs8m3dtD/T7PmtVqluDIspxv8aporvSs5bD
         vTdzcjh2ZkL2EP33LKInN1Ix7csdoSQy7qZi22fClc2wjtUpBv1kX53GDNC+6fgau3Pf
         spMUDG34+fs/x6wX5wtLoaP/ufMfZkZP174hA8xqySXb/1co/x6vHnnC5xWhjCK33IuV
         f+DWT6G/BJnf9CoXcbg0iMGdU0AMiAY2+PFNVnRda3/IpKhT5dx7dDLjkTSIaBIWhz/s
         mBAw==
X-Forwarded-Encrypted: i=1; AL+hErFJsnaOcfOF21pMeo7KG2CZgSH+hYntCJVUKfXu27Y/fow/rCTQFERYv8u0IuexvyRoyuwJIjw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Sgd698rqXuqKZzSdkS0xUL3Hs6U1gjWFRC7LEP2DLrzWIdUSR
	8FSyAfjieqSMF+Czt3Ju9BBd2HrjefMwnS3+rOfe0QoNUbVhosrOYGWlHxuCMFkt2d+uYEOlvf0
	lOkWXWmYDBBkpepTfPR9Z9TWJyg==
X-Received: from dlfz25-n2.prod.google.com ([2002:a05:701a:8459:20b0:1b5:897d:6e5a])
 (user=yuxiaozhang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701b:2815:b0:1b5:2746:8cee with SMTP id a92af1059eb24-1b5568c342dmr35596206c88.18.1796182571664;
 Tue, 01 Dec 2026 19:36:11 -0800 (PST)
Date: Tue,  1 Dec 2026 19:36:07 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202033609.1934503-1-yuxiaozhang@google.com>
Subject: [PATCH net v2 0/2] net/ncsi: validate response packet and GMCMA lengths
From: Yuxiao Zhang <yuxiaozhang@google.com>
To: Samuel Mendoza-Jonas <sam@mendozajonas.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Paul Fertser <fercerpav@gmail.com>, Simon Horman <horms@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Peter Delevoryas <peter@pjd.dev>, Patrick Williams <patrick@stwcx.xyz>, netdev@vger.kernel.org, 
	Yuxiao Zhang <yuxiaozhang@google.com>
Content-Type: text/plain; charset="UTF-8"

This 2-patch series fixes out-of-bounds reads in the NC-SI response RX
path:

1. Validate minimum response payload length and pull the common header,
   4-byte-aligned payload, and trailing checksum in ncsi_rcv_rsp() /
   ncsi_validate_rsp_pkt() (using size_t for ALIGN() to avoid 16-bit
   wraparound on 65533..65535), after unsharing the skb with
   skb_share_check() and replacing post-validation hdr->type uses with
   nrh->type.
2. Validate that the NC-SI payload length covers the fixed GMCMA header
   and all address_count * ETH_ALEN entries in ncsi_rsp_handler_gmcma().

Discovery & testing:
- Originally found via automated LLM-assisted code scanning and verified
  by manual code inspection. Not observed in production, but both
  out-of-bounds reads were reproduced at runtime on netdev/net with
  ARCH=um KUnit + KASAN (length=1538 in ncsi_validate_rsp_pkt() and
  length=8 / address_count=0xff in ncsi_rsp_handler_gmcma()).
- With both patches applied, all 9 KUnit + KASAN test cases pass (0
  KASAN reports), covering <16B headers, payload < 4, length=1538,
  length=65533..65535, GMCMA address_count=0xff, Ethernet-padded
  length=8 / address_count=3, GMCMA payload=4, odd-length checksums, and
  shared non-linear skbs. Also compile-tested on arm64 with W=1.

Changes in v2:
- Split into 2 patches in response to Sashiko AI review: move skb length
  validation and pskb_may_pull() up into ncsi_rcv_rsp() and
  ncsi_validate_rsp_pkt() (Patch 1/2) so short skbs with large
  hdr->length (e.g. 1538 or 0xffff) are rejected before *pchecksum and
  ncsi_calculate_checksum() read out of bounds.
- Simplify ncsi_rsp_handler_gmcma() (Patch 2/2) to check min_payload and
  address_count * ETH_ALEN against the already-validated payload length.
- Include discovery method and runtime ARCH=um KASAN reproduction
  details in the cover letter and commit messages per pw-bot feedback.
- Note: the pre-existing ncsi_rsp_handler_gp() bounds issue noted by
  Sashiko is separate and left for a follow-up patch.

Yuxiao Zhang (2):
  net/ncsi: validate response packet lengths against skb
  net/ncsi: validate GMCMA address_count against packet length

 net/ncsi/ncsi-rsp.c | 43 ++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 38 insertions(+), 5 deletions(-)


base-commit: 76fca30e8d34eb151fcf4f363b51c21b7e8c4709
-- 
2.56.1.839.g22a8290db9-goog

