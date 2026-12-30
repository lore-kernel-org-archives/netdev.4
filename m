Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798654905;
	b=boayqVeFMsCZVW7Zu9AfodA/iF4oNRUi+tNdfwjEAGD96EqqjNBgzedRO8ggab8Mih8X
	 Ri9vJhI3OS1ZL4AU0GajLSISiArs/ZaWgOzpSQWGz8Iu82WC7AUKWcAPyYTiM7HafZlpp
	 diGtb55cyxNgDpjdJwyoSxcGD21wSduFyS5K70L23CriSOcwGkH099PWLC7qDBgXDidLz
	 INFmMX+reFJundcIYLa4vBZL4sfJv6m7HjkHMcpe1WBMKphRMS2cCQkNtCiiUoEKLmMm5
	 YiAh9Yn1Ycyks2yDGy1LBBEpkQZhCC5KC1Rfu5zYiilhtDTkVnxMWshLNTgsBOzZcIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gr4UJxC2RyFMAdKz5YZs0ag8nXb8m5M+1QhOIspdC6Q=;
	b=QFH6ClU8kv6P3K1Ltn2VjgPIBSEt7oE1Uc/Kw0YtefFQmQksgBlTXlNSs+TAmxjwTDkD
	 IxUrs7ve+s2tlT7+lB4Pl453DQ9fB0kI8GvQgQUTDR0GNDGJ3hmOUIcvFr7pZjsXa+1Pq
	 8vWc5nkmCfeCcNI40tawDDYVw9nm0ZJvSNv0UWDhZ4L5FCI4V1R5uOoqRY1ZT80X8RIb6
	 OgkEdmgCmgyfG5lqYVIPnMNDHPaVpsV8cNLpPAhH1ZwZSg6pGgQHxfnmLT1QZnkjufagO
	 N58HG5QYw+P4aPQ/M2PIb+JNF4Cmc6PNjqWOiezgRZ+0VHlmGia0EdAVg2XVoDoLguQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PHYtFpn4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB95606A684
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 18:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBB95606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PHYtFpn4
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55eafee7931so106044021cf.3
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 10:21:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798654904; cv=none;
        d=google.com; s=arc-20260327;
        b=DKEPXKKrIkjpag2xYKZCYNoYBKq7QH0LJYowobWsFxvJbJhiNcHCCsFY6+LRHMMRFy
         ljqoANs3G8/H2WQP4lYhf06DDmJKzv8BsmCudZ8KZrKnmMtsq82slmt3DpQeZqyW4Oyg
         qvMJvZFONvUhn5BlePxYwrHHyWilNrAzCPYqNFmUSb0OPjxHzvlRc5Cxneo+le0231St
         b0v73EaZhWyXYXyVvBlaZRlBvaFTM4vfeR+1zHDGkGX3KLAKGCD4mufXNGwNCaNo/ZDM
         THzgpGEQ0WZTjiJEVVS34kT7HAe/48s6w6YgqXILaAa65ljb4Ti5JDs7jzVGbcjm+G6j
         x8QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gr4UJxC2RyFMAdKz5YZs0ag8nXb8m5M+1QhOIspdC6Q=;
        fh=UJQ7iLeu+QoZdzL+pP8b4jTcT5pfUOaLaes6ySiYVXE=;
        b=NUitatbHVKekrXZme9xFMaV1ls3SnULIEkCPpmpUSqw70vspxo/2Y2XMq9cNthFRLE
         UmtzlED8LxY4CpKNOMC/lhc0t2bSzW5XYHneMpWaVNbDZmlQRlHiMN1sT3xCi8+46OIM
         0tVzvZZO1uPNBUPZj7ZnmTXCQUWqrYBT2zFw/DjhRmd3dSDBb7386gQ/z/D7i2O1KcqQ
         OeuhDzMH9JMKSwLjbKTeDwI/L1QrEPK8H1/I494F8TlHyLr+Vzv0scXWvtUpRa1qh87Q
         W7ue3TLm8bTTqi7HpVlwwiBTHUG+/JuM4VjrLZWVQZkApQwqk34aFCOAd/gjrJL9LU3B
         pjwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798654904; x=1799259704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gr4UJxC2RyFMAdKz5YZs0ag8nXb8m5M+1QhOIspdC6Q=;
        b=PHYtFpn4k5Fj7p7OP3OlRKvBcQpMo56zPmQgGwTwc8yJlh9xHe3wZuN2ud9kyAgOXi
         g1wHKaWopuguZvyrMKlgsB5TDHBiVAvsoaDxpIzPE1ciCiFGEloS2FzLJL9aMhJfReGg
         wMIef0zuYHn93DYbVjG9zjg523vAZuo9H/nza+vRl5T/KrL7hgmfCaJu4t1esu9IGTnU
         RJluOD0EkWCY3Ujaf16gvs+1DVJ5VNkyNrRUww9JAaLOEYrk+czKMlgCYCzL06l9Qicx
         CkNMM4l8hbLnb//1wM94Am6hBCpt2WdehlZIWo7EXbe+1CLj39cnIfiSukJbeEYjJBz+
         weRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798654904; x=1799259704;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gr4UJxC2RyFMAdKz5YZs0ag8nXb8m5M+1QhOIspdC6Q=;
        b=aFr9J4Q1izYeWzB1xQLTRQdwMe9WyUhAcFgbSVtzT3uLlaawuRsVjNvKfmFe+q1iNW
         YBnxQR6nY1cKL922JftcZZQcwBFeWplHYnrPQ3435C/au1B8y32czOuyAjzEhCNqSOE7
         6lJxMLqpkQMRbKinfpPnf0Sxz7s0rypLDH7GShj27DSCeJ3gye7PojD70Okw1S9B8V5Q
         iJ28AojDMFAetvD0CkmIY/LUOdRyGqUiWj+6gCFI4cYEjp7EeP2XXY5BLB9TVZEC0t67
         7FExcnly6FX2sPQ3V6vKNlqqM7tR+n/jPJoa/XW0MiSBlRLKFG3/s5kNeKtdz6MY+k71
         7mJQ==
X-Forwarded-Encrypted: i=1; AL+hErFtQRm9vPsdG3ggOuN1tPbiNfoeIJ+BhKkwHg6Mm2NT6pZVif30aKT6/TlX3jViglX3GVBEpWM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6v7nD30gzBgSvmRLo6750ZlAAekkPFwEJFucICbi4Vy+ZCaBl
	owS/bEJQEAlmEpbLieBw+qdyUxtsfayt6WPQdMjLW86b2KamPuSWSOA6wO6bV/OW7vxKo7TGGwj
	E3HZwkZZt8oQbo1RoBHYoVFQcmhHR7Cs=
X-Gm-Gg: AZFdTZdz5etrQw3FyWSB35lw3+UkzDzQmRlvOhuwYfNAez3VGvdwqOqP1ba5QmuNJJU
	g6gZBpF3+/VdnbUCIdJkOzM54cCnnxYk6rC2/57MQGxI8LiAwK+kgVv8lymGt1976s8KNPlFNea
	UhJos7MxyOJPMqPqqXSmsd4htiqUwXZbqMYq+xIVRCi7PAquPNFzOOCkiXZGk4kPeT8XX6kNW8c
	TLfSmqS2zvKavpplPsAJa/wLY2BDgkqgpS+5qIap/CKMGb08kL1uRuaZtZ0xZAa5lg9BHYN53VH
	GEUzSAjLBwReoWob+vykNW9xu+LabAndTO5qyt2pDcIFnvWt83mKLUHtkAYemnR/WTI9O3dm8Ef
	mFZPqVKf2OHCYR8k4VyCd6uMTjbrczCuNkdbY8tDR/jZoNZM4NCO5VfgjQopb
X-Received: by 2002:a05:622a:8708:b0:560:8988:e9c8 with SMTP id
 d75a77b69052e-5608f4c3d25mr434306041cf.22.1798654903875; Wed, 30 Dec 2026
 10:21:43 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230082915.47911-1-gargarnav2007@gmail.com> <5e55fb80-5644-4da3-aa1b-e9d20c767b98@rbox.co>
In-Reply-To: <5e55fb80-5644-4da3-aa1b-e9d20c767b98@rbox.co>
From: Arnav Garg <gargarnav2007@gmail.com>
Date: Wed, 30 Dec 2026 23:51:31 +0530
X-Gm-Features: Aa3M54rBInxzrEpsmFJVA86gK9Bpn1SurH7BVxq8kaHBlcSxKBtVfy3j0C2uWMY
Message-ID: <CADNP_krchnXiQfCLa9mqALgMPFROz5rrE+7XD-ahOqSpkafO+w@mail.gmail.com>
Subject: Re: [PATCH net] vsock: drop the transport of a failed connect() in listen()
To: Michal Luczaj <mhal@rbox.co>
Cc: sgarzare@osdev.it, bobbyeshleman@meta.com, decui@microsoft.com, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, stable@vger.kernel.org, 
	netdev@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-hyperv@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yeah, that's nicer. I went through it and I think you're right. Once a
connection is established the socket never goes back to SS_UNCONNECTED, so
there's nothing for release() to clean up here.

I tried your version on mainline with my reproducer (fake G2H transport,
not real Hyper-V). It crashes without it and is clean with it, KASAN and
lockdep are quiet, and vsock_test over loopback passes.

I'll send a v2 with that and add your Suggested-by, if that's ok.

Thanks,
Arnav

On Wed, Dec 30, 2026 at 10:06=E2=80=AFPM Michal Luczaj <mhal@rbox.co> wrote=
:
>
> On 12/30/26 09:29, Arnav Garg wrote:
> > If connect() fails, the socket goes back to SS_UNCONNECTED but hangs on=
 to
> > its transport. listen() is fine with that, so you can end up with a
> > listener that has vsk->transport and vsk->trans set.
> >
> > The virtio receive path doesn't expect that. It skips the transport che=
ck
> > for TCP_LISTEN, and virtio_transport_space_update() uses vsk->trans as =
a
> > struct virtio_vsock_sock as long as it isn't NULL. If the failed connec=
t()
> > went over virtio too, no harm done. But on a Hyper-V guest vsk->trans i=
s a
> > struct hvsock, so a loopback connection to the listener takes tx_lock o=
n
> > top of hvsock::vm_srv_id. That starts with the local port, so the lock
> > looks taken and the CPU gets stuck. Any local user can hang the guest.
> > ...
>
> I'm not sure we need a full reset on listen(). Could the whole fix be
> simplified to
>
> @@ -1986,6 +1986,12 @@ static int vsock_listen(struct socket *sock, int
> backlog)
>
>         vsk =3D vsock_sk(sk);
>
> +       /*
> +        * If a transport is inherited from a failed connect(), drop it.
> +        * No point invoking transport->release() for unconnected sockets=
.
> +        */
> +       vsock_deassign_transport(vsk);
> +
>         if (!vsock_addr_bound(&vsk->local_addr)) {
>                 err =3D -EINVAL;
>                 goto out;
>
> ?
>
> thanks,
> Michal
>
