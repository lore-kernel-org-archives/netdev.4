Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796791445;
	b=ufj/vKBT22mdljUWzwBWdVhrzYUQFf0BJLJk4udrwoYvYEp6Mg9jmpwLZkN4A7/9P5PY
	 dG7EXFRQclZQ9Cc/2xXh0m2TElbyf63lPeaFP7jcHyHeUvu1JmmNSDkSh97cf9vO8gQ9R
	 SfSFUNTJIJoI8J54RplVnmErsLahhvATTytVUN3bi3gsyRuMHg7CXjxNfgldckGuhexLK
	 NKrGKb5c6PMSNljCgUb7qdlW1ThM+a0+G52B1r+g9Z6e8wD6H5ux28+ADo58KEN4lTJE3
	 n9l7SlzjQ3oVrPoBa5ymW85GWWP1jkjRXbDA39YcHE4GtG0asAXvZHtH/iMBGC3wL2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Egr6gvMVg2TMFb+PDLoJEGFDIsJVN08RBHCRqeJJ8Ho=;
	b=JiS+fCn3KZwaLQKveqBgo2LAiPmgsl5Mff6A7kRv+eZXToZzw3L9d8sotrsmJDAyX8ku
	 IZMGAVytck4t+xEenlzgvdUi79C+vSHOhE0qvAVfPFgnI+MhPO+6tkuzSdIC2/cYx8khq
	 t/pC5mjQX2F8pk4Ux0VqK63c0P3SXVyWyfLrM8jX3Q2xQI11chYNZUotJFsVZV9ViIbmt
	 Bpe75E4YrpdDHKFEpBEs4FhmJn/wTJOlpvXNej/ZdiPneTEXZx4hm/bmL6586xE1MUKWR
	 QJ6h7REDKJ4oZsdr+JCvIBEcZ4O2gtGgE0dfW4hhlNUzPclBSigbIsEDICIz0ldWMEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yu2k56JG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A8D606A32F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 04:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A8D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yu2k56JG
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso5154595e9.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 20:44:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796791443; cv=none;
        d=google.com; s=arc-20260327;
        b=f0/PWzVUhZEBN5Ws0Hp/cqdEhm9wJzIIdtXGPlL5dbw1RP5WeuZgIZS8p2GIcBaANr
         SIpCpiSqyD5xj2BCGwRy1XBAJbqYKV0lwU+NU7rTtdEvEmZ7PN2Wbjyh0tymhE07PU5w
         iRxaYD5ZBzJlNFpd5rXN7phWJbIdCzDvqMudQcCwxHbT0MPie3T1j7prT0IKPXeKjfbS
         lyzGJT5i7nep4d6MXjql03vwL3tIsOddZ3HXBCpvkO2nhr4iVjqkW8R7JVgUuBmh4wM8
         6lV/uoY8n+RJQvIbLVkkFnPv0MxLSZp1/Dvp6QbC953f7iXm3ycahPzlzxH7+waTW1/q
         DAvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Egr6gvMVg2TMFb+PDLoJEGFDIsJVN08RBHCRqeJJ8Ho=;
        fh=kCGhvZLYqq44J6ghsZhudicJ7uwzxDXlwneKIm0JG9Y=;
        b=IdQo7tWKgY7jleThPhwLZJzRyhFQ6mHjhmphCVv+wa4wWwuAwSr4Y07N9lT+2PCsZq
         CLFLBGye5yhrAA81fQ8zpKM7tG/qtVOJQPz1ayQU9gzKcDIP9jg/XPG/tm5+jZLXumY8
         8axoLWF3q/OooGDC0ykSaGXvnUuZ4B03kngJxh+UGGVhCtrwKhy5gI/DgzSnrKT6eeHu
         xDsltBNLaM9ZMVpsOX/waoIWwwe8ArAiCTs8AUKLzhuAlJs666rN/xV9xcZTFp4CEXlY
         7PzjwGNCUydjw0iBvyXTQ5BOIvLO7L2WlIuHRzkXj3Mv/+h5cGIbmKxi1z1vmQaQKgUv
         kGKw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791443; x=1797396243; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Egr6gvMVg2TMFb+PDLoJEGFDIsJVN08RBHCRqeJJ8Ho=;
        b=yu2k56JGhf14ILfYY8fnZpucNFBIpAJOV98W3rKUcMDxjyHHuygtiyfuuIzBvmlL9e
         hQiWtt/ZnW8Wv/vY02u4NRLcwsR+zHusfIvJOEvUIs5vsnYb+Bi1vc70OzYmgYzX86IB
         AHFqO94jKM5MoQ44YLuDj+gz36Mo7hGMuxLf0l4NQrC7AYBfiOOk4bcGI/qB3PFHl7aj
         U7a9Fq96kNKd7Iu9DMd6viHGSIz8h9kGW8alRCQMFSrwP9Vz9IOJVKSJxa+WoRbjgfxn
         mZPvX1yyvduayBPihezhVrgyvhd+0O9tqnBRxme7miRNqGwqvNjHzo0n4JfgDImcXklt
         cCHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791443; x=1797396243;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Egr6gvMVg2TMFb+PDLoJEGFDIsJVN08RBHCRqeJJ8Ho=;
        b=bKUFqJrF0wjYFshqQ/+70voAAJilhUEzyPBC42oa6XhElfPwAkAv3XgVgXlk/bjBGC
         rjVsnKvydQrCdBXiw54JKx5ayQbak5/XK7TQdy3X9awSzHW0YCyuGhQ0koumkYkPhy7s
         ewhaEeme7uAd3eGhp6fWwsOZlUXJiQ8g0BxQSg+9t6aulL4/RwZcsPJWSau0vwHudFEv
         sswkiiPleUU/GkOsCBT9Gr1s3D9WXQVa767QE/kGm4BVVKatJ7WMur5X31q79na1eEUz
         Idf+dZ+RWivwkN+w0wVMXZEr0KqnYeIRFBEJScIh9CopZuGMuMoBknaA1CckHY9XOAC8
         amPw==
X-Forwarded-Encrypted: i=1; AL+hErFWAmdDYpw/F0gXo+gZfLG23gdpadWa48bFm0TzZKQwVnsD9mbRhRhhDOr+uy2jTG1i03Zhdyw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MknUv7gaCwvIMNIum0pGrHhdRiuj7lDvVBVP6BDOWKhtVOMAx
	yl22L20M1cz7yGKuYHu8XyKi4vNz8CFqqDA0vTKbgiGrjsN0aYrpdm7udIusmte64PNWuNWIvql
	tu6RGx7cd8IOXHW3Uc8eHuuqJrkK5g94=
X-Gm-Gg: AZFdTZf264pSrTKpnlXyMZg8nyTE7A9gOEJDmCZraF1AtqFRMVf6OTxmg3ktMD8uv+6
	FTcQaGKqJnHZmVhMgfqPf+GrHkJXT0opf/iZyW+sgjxyX0TEmB9j1RDH5x6Mc9ZnEzqdxHdFw9I
	fumrlQbYCegSu8ZAXDp9yaHoRX+SY7WVycohjoZB9JUsgcR0UznTzWHp+O3gw5yk1eGDJ9fJuB1
	1mWSMv9f/rLyOBBrI1uNCm4H0DuTuYt78EzcTaNmTUy1kuARhJ9BFvLkB/E5kfF6iEtDzKi333Z
	br27r/asnF0d6xmTxVz9TkzH9KjsdiLv0xboMgZlK/4D7UURsG2kZfFESBJLMqysN8Um2YAhjkH
	jY68lljkUh9Cxx8vCAv6mJuizAFo/JJs+9ano8tzV0cW2LCnJdtSVthnvPZ5jwy96ZO4p26THFY
	9AHZLbjbAzWruvvB0=
X-Received: by 2002:a05:600c:6744:b0:4bb:6118:4c9a with SMTP id
 5b1f17b1804b1-4bc0ed519eemr30445855e9.30.1796791443173; Tue, 08 Dec 2026
 20:44:03 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-smc-mr-v2-1-84586876eece@gmail.com> <axdfpWyD42Yokxxp@linux.alibaba.com>
In-Reply-To: <axdfpWyD42Yokxxp@linux.alibaba.com>
From: Wong Steve <shyckless@gmail.com>
Date: Wed, 9 Dec 2026 12:43:50 +0800
X-Gm-Features: Aa3M54rJ0HG_CG6zAYwr_lSPPLe76CF2_u3LpZSAl3rFWPDynfU-2znJaB_XUk4
Message-ID: <CA+X8SdhL3kjYtv0DBva8rhdp7qS5D-f4mVxg8n8BHHfgqoG==w@mail.gmail.com>
Subject: Re: [PATCH net v2] net/smc: deregister the MR when SG mapping fails
To: dust.li@linux.alibaba.com
Cc: alibuda@linux.alibaba.com, sidraya@linux.ibm.com, mjambigi@linux.ibm.com, 
	pabeni@redhat.com, linux-s390@vger.kernel.org, tonylu@linux.alibaba.com, 
	kuba@kernel.org, vulab@iscas.ac.cn, willemb@google.com, horms@kernel.org, 
	edumazet@kernel.org, netdev@vger.kernel.org, guwen@linux.alibaba.com, 
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026, Dust Li wrote:
  > I took another look at this. Since SMC requires full mapping rather
  > than partial mapping, I think smc_ib_map_mr_sg() should clean up /
  > unmap on partial success, similar to smc_ib_buf_map_sg() [1].

  Thanks for looking again. ib_map_mr_sg() has no unmap counterpart, so
  a partial MR mapping leaves nothing behind by itself. The resource that
  leaks is the MR from ib_alloc_mr() in smc_ib_get_memory_region().

  How about this for v3: smc_ib_map_mr_sg() checks for a full mapping
  itself and returns 0 or -EINVAL, like smc_ib_buf_map_sg() after
  Mahanta's patch, and smc_ib_get_memory_region() deregisters the MR it
  allocated when that fails. Would that work for you?

  Thanks,
  Suyuan

Dust Li <dust.li@linux.alibaba.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=888=E6=
=97=A5=E5=91=A8=E4=BA=8C 09:38=E5=86=99=E9=81=93=EF=BC=9A
>
> On 2026-12-07 15:35:27, Suyuan Wang via B4 Relay wrote:
> >From: Wentao Liang <vulab@iscas.ac.cn>
> >
> >When smc_ib_map_mr_sg() maps fewer entries than the SG table holds,
> >smc_ib_get_memory_region() returns -EINVAL with the memory region
> >still allocated and its pointer left in buf_slot->mr[link_idx].
> >The caller only undoes the DMA mapping and frees the SG table, and
> >because buf_desc->is_map_ib[] is set only after this function
> >succeeds, smcr_buf_unmap_link() later skips the buffer.  Both the
> >MR and the pd->usecnt reference taken by ib_alloc_mr() are lost.
> >
> >The stale pointer is also harmful: a retry takes the "already done"
> >shortcut and treats a memory region that was never mapped as valid.
> >
> >Deregister the memory region and clear the slot before returning.
> >
> >Found by code inspection. It has not been seen triggered.
> >
> >Fixes: 897e1c245773 ("net/smc: use separate memory regions for RMBs")
> >Cc: stable@vger.kernel.org
> >Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
> >Reviewed-by: Dust Li <dust.li@linux.alibaba.com>
> >Reviewed-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
> >Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> >---
> >v2 is Wentao's patch from November, resent with the review comments
> >addressed, since no new version came:
> >- Add the "net" tree to the subject prefix (Mahanta).
> >- Drop the malformed Assisted-by line (Dust, Mahanta).
> >- Say how the issue was found (netdev bot).
> >- Add the Reviewed-by tags given on v1.
> >
> >I found the same leak independently and checked the fix. Compile
> >tested on x86_64 (W=3D1, no new warnings).
> >
> >v1: https://lore.kernel.org/netdev/20261104022812.1484233-1-vulab@iscas.=
ac.cn/
> >---
> > net/smc/smc_ib.c | 5 ++++-
> > 1 file changed, 4 insertions(+), 1 deletion(-)
> >
> >diff --git a/net/smc/smc_ib.c b/net/smc/smc_ib.c
> >index daaa8a72da90..fa21d269196e 100644
> >--- a/net/smc/smc_ib.c
> >+++ b/net/smc/smc_ib.c
> >@@ -735,8 +735,11 @@ int smc_ib_get_memory_region(struct ib_pd *pd, int =
access_flags,
> >       }
> >
> >       if (smc_ib_map_mr_sg(buf_slot, link_idx) !=3D
> >-                           buf_slot->sgt[link_idx].orig_nents)
> >+                           buf_slot->sgt[link_idx].orig_nents) {
> >+              smc_ib_put_memory_region(buf_slot->mr[link_idx]);
> >+              buf_slot->mr[link_idx] =3D NULL;
>
> I took another look at this. Since SMC requires full mapping rather
> than partial mapping, I think smc_ib_map_mr_sg() should clean up /
> unmap on partial success, similar to smc_ib_buf_map_sg() [1].
>
> [1] https://lore.kernel.org/netdev/20261204055639.228261-1-mjambigi@linux=
.ibm.com
>
> Best regards,
> Dust
>
