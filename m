Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798749769;
	b=O2Y+fcT1uC+CCoIFpDIngVUgDknMizrwsRo1al8EiLfTShYiIf+hpCWrvsYXqIBe1gqn
	 m7D9xdNWyWSIi+hlumPF+n9y1PGKt31/TrVINh2ZkVniXqIUMIAbB4pPCSCcA+7zMDh4q
	 CB7ffUh1oLmS6s1IjPB0crJlSs7mAp6t6Oskykf7xwDhK91KFUNwuZHceMbR9t/Rn3xtP
	 6dP5Gv98FIVrkjMFsiDU7xx5pBnOadVLzyaqj4BKZ4lASKXmA9rCviq54UxRD5NOMJVXr
	 xC2ruU8oayeyTrqDZFBlvnFthySONhGAW0uHjuCHHbRMwMaJluzi0xfs6ny1l956vrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YjArpZ8e5pp6Dl7SuS75SwrrUalz6gqwLdl48nxs5nk=;
	b=MdR6dSWnsJusku0Rs90myPEe/ObNLnKOkrEUP44zd1tgcmBKFFjzN21y2twO1CoXzFZG
	 Bgx/uVIhRAQnD7PMZaGTWdYDUxMnfAAjPy/dsNdZgKrk3yMFJ/hRAKsV7515LfoFovW/4
	 c9B+iZ2/1xjaim7c5wRgAHusNp7Pw//28CE1YYBUYIolEi5Z8ikhzSH/cctTHFbTCOq4V
	 bVobHR7+10IsHy4NkSkd8YvdsfvVIhY+DkfdCXf7ivN9hD0GOA3hagJSWDRjj927IOiJM
	 AOZDm8EgFHKtUX5lqUY3b9f34n1xpWPoIR9WYm1CgYo99rCeIULllsYGPpQ49ZGjd0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=fmRO5+IB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A28606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 20:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48A28606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=fmRO5+IB
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7d2eba2b74aso4563968137.2
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 12:42:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798749767; cv=none;
        d=google.com; s=arc-20260327;
        b=VFuYZahXs/3nGvzYSy39Yyuy2GTihEzrHzjWwLv9gGUwDX+GMTOOjk05gpJXCgujXP
         tDngSc+koVjQ/rK0VbNFBI73AYO7/sJn1xeIw2rpJrTb6m0TwrbbyMRia9LKof05Ga0P
         DFCxBGMwloSXtCWMLlI1uwxyygFktEbI1AMxziu5/aEWfBO4s7KzG0zoNU6EO0q1zXVE
         MTUDoP2aHRtwrpN1QZ8xHmjppG7Qa+wjzFyElOAgq8UJFf149Bs3d8Ve2bg486pfoaXm
         YOOvhbiAZi7aGdQmWqo/cHSHE5J48CbTx/L+n50RDBcx3PnoGSLf8MfOed1rWOKH3ZUY
         1YdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YjArpZ8e5pp6Dl7SuS75SwrrUalz6gqwLdl48nxs5nk=;
        fh=Tlho4TgQWus5Dss3QSrC6wCxRiSBhEMuKOXLQWZ1R40=;
        b=p3Zeqa8cgjyUAhL4yilUIdCEWgMU+6HxV1Rs7nO7E5t7buBSOPCyvdZw2szQBpSj7C
         VMecWfNVU1fOWNs9aoneD7okFGGlQ8jz35XP4nKFfxIn+zeFymudggTZbVPbzFVfU7Vq
         ZjPuIYJlzKwiwGxB386m8wPrA62lL9jtyNB/al3lj4lC4MbI8w1ToLv1sW+VFIYlMivY
         DWXVm5Voknq0mXLNZ4to9qiR5Qu2CNrRJ6dx2os0M0RfpUiWUgOclrgnTjNPO/Xpv+c7
         7yY2JgkpaMHaTCf3322T/OsRR/aXpwTSQmMKCfHIOj7qQSJ21/ak+AAPRNIRvs9uTOz5
         FwgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1798749767; x=1799354567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YjArpZ8e5pp6Dl7SuS75SwrrUalz6gqwLdl48nxs5nk=;
        b=fmRO5+IBy9/SFwhr1U3k99C5ZnWxnkXpYa6yhIElHnCieZx5MVM9Hq4z7/VbxEs8Wu
         DyDyhkwUMC1hCuaXll1YIq0TBT4p3B3kduUc6EUVyJtR6phP5qGiAuZl+HiZ3qILy/AE
         pXjRHXq4HG7FNZr+2qd6hsJ6WaACr4x2i3uqtWXpltEcO4rD+7kTNAlMD6r7nYnOlO+S
         bveWtGu8xwXpVSwN7ipMFwRad3mQ8oTUwUneB/HyD9h0IMyvOsOKJKLBxUbohUYvJztB
         zfQ6/KcgrOvltZQApGdK8wHVIv0vAg+7IR0WA9gGiAXc4mTnRsPB+C3Bubi4o7clVAbK
         T6hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749767; x=1799354567;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YjArpZ8e5pp6Dl7SuS75SwrrUalz6gqwLdl48nxs5nk=;
        b=Tm6mqjLz8FbeDrBOUrKISZhfWbPjC7ooXkR7uAQc7ZxYiHUN3WHtUfGdpP9ILFyD3D
         CEn5578V6muWe/eYcNyKylJa9a72OHNn2BJipubnlzXJI7PtBZqt+eS683LKA1NMn6Er
         Fpxv9x/udIyWZH9lpNSu4KE2GsDUtAEsFL/kgZmi7+wDD/zbb3pFYynFFqOyBRVL/mkQ
         o/gJb3GYvexemrefd8bGOKgQfDbQah+yhwlV5dtkHJvzl0GPivEVSr/yjBJYsyGOLdAs
         X4WbUnn5X2b6OkXda7w2guCJUhs9P0Bjjlz8U4iC7Va8cC8JHNes+sZn8qslUuVx48gC
         CoAg==
X-Forwarded-Encrypted: i=1; AL+hErED6xMLAuB5/YKidzmqL2CZpF4knxuRP4LJ6ieC7R3BVu9uz5nrg1lIen1M+bT/Rq8O+Xi46co=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnCBIJrPE4wBTR0LGazVhs5qKquiR0KkEu9hViPDZ61cINrcd5
	jHTtbUxKxxjfIEHarXdnu6TRkA8wbFbh2dKTQ62x/Ud4Y2qdLlXd8e4HTmjcCXXTEQgH+YhTrQQ
	6qgmy3AEITvnCSb44gRE+GalzLJ4E2huhBtzBL4mBIQ==
X-Gm-Gg: AZFdTZexBDJBXhvLMWqy8kRB08K/AOc6kyCImqh/VLhguEGZ+5HfbzF7iSVu2fmTj14
	PpdGql9LkiNtopP12pASvb1iK8Vteq+51vhZdVJjphz/Aej3pYmzLLuOoRRw7XMYb39M69N2IIU
	GjK2OOOLxQlolIqZvRtxeeOwFVTniTQ67+9rByr4fDOwRDL6o8GLVofC0SsBbKCQZ5FBoMrl628
	OUFnns7EQ7yTIaynb90rhGUayQBN9H86T/8Fx8dV9G9/zC7P/ZkoGupN/vRiVZbIPUb3CeIJwsa
	WaDS0Pf1l5XAQP84dml3OTz7L6VGiI4ZxmFeK5dj5sB5w1EZ1Q6tx4p1ZOdrcVt9hbPg6E2Yaga
	b9YEv7LFzcrerPSmiXzKNbMQv4s/iXtdMMLq0ej/9GVhqygS7Xi+in+aoV9od4gk3e3Ng2tdrvV
	qFjFrojr2KsGoJt+9wR/639ds9JvN1jRVpkOAhBnHzjMGM6txbXEqRJRhqlekq2N7O4/uGqhMFE
	L+eOfLE0ZRFUJpHlUaSQTezFSsqQd+PJh4OlGkImtl/oA==
X-Received: by 2002:a05:6102:41a5:b0:7cc:1b19:9258 with SMTP id
 ada2fe7eead31-7ddbfe51a1dmr9479013137.3.1798749767066; Thu, 31 Dec 2026
 12:42:47 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218180001.50146-1-rjethwani@purestorage.com>
 <179767200802.2230173.1578130417650229723.git-patchwork-notify@kernel.org> <9e7fb58f-8850-416c-9c2b-55173350694e@redhat.com>
In-Reply-To: <9e7fb58f-8850-416c-9c2b-55173350694e@redhat.com>
From: Rishikesh Jethwani <rjethwani@everpuredata.com>
Date: Thu, 31 Dec 2026 12:42:35 -0800
X-Gm-Features: Aa3M54qbjvwk-B-kZezRgCwHXszxe-yvM5qpO4hA93buY5Al99XhxxwUPoW7nh4
Message-ID: <CAKaoeS2zgu3p7ftq4mNh9QwgGY-0fNK-0zczwDL0QyFzEkzFVw@mail.gmail.com>
Subject: Re: [PATCH net v8 0/3] tls: fix device-down socket lifetime and
 offload state
To: Paolo Abeni <pabeni@redhat.com>
Cc: patchwork-bot+netdevbpf@kernel.org, netdev@vger.kernel.org, 
	kuba@kernel.org, sd@queasysnail.net, john.fastabend@gmail.com, 
	davem@davemloft.net, edumazet@kernel.org, horms@kernel.org, tariqt@nvidia.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 2:13=E2=80=AFAM Paolo Abeni <pabeni@redhat.com> wro=
te:
>
> On 12/19/26 10:20, patchwork-bot+netdevbpf@kernel.org wrote:
> > Hello:
> >
> > This series was applied to netdev/net.git (main)
> > by Paolo Abeni <pabeni@redhat.com>:
> >
> > On Fri, 18 Dec 2026 10:59:58 -0700 you wrote:
> >> This series fixes a socket use-after-free and incorrect TX/RX driver-s=
tate
> >> handling in tls_device_down().
> >>
> >> Patch 1 sets sk_validate_xmit_skb while holding tls_device_lock, befor=
e
> >> tls_device_queue_ctx_destruction() can drop the socket's context refer=
ence
> >> and allow __sk_destruct() to free the socket.
> >>
> >> [...]
> >
> > Here is the summary with links:
> >    - [net,v8,1/3] tls: fix socket use-after-free during device-down
> >      https://git.kernel.org/netdev/net/c/66ab6a36203d
> >    - [net,v8,2/3] tls: restrict device-down TX fallback to hardware TX =
sockets
> >      (no matching commit)
> >    - [net,v8,3/3] tls: use TLS_RX_DEV_CLOSED to skip RX tls_dev_del in =
device-down
> >      (no matching commit)
> The patchwork bot has been confused by the similar series I applied:
>
> https://lore.kernel.org/netdev/20261210122938.75109-1-anantxgarg@gmail.co=
m/
>
> patch 1/3 is AFAICS exactly the same. Please check if 2 and 3 are still
> needed on top of the above and ev rebase.

All three intended fixes are covered upstream now by the other patch series=
.

> Thanks,
>
> Paolo
