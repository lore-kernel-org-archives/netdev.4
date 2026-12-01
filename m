Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796165672;
	b=KvOFGGxqeLMuei8vAdgWzCK8+EQV7o3S51gg0QsYsQ5pEizDzEhrKuo1SQO5uoUFY6lO
	 2t7lNwioJUYiRWJ6xTdAeKBaAvTTF3JxgUXyK0HvdEBmXrf2tMAAyFzCdQfITu34fXHGo
	 c4kHDYfo5Ask/ykWOI/wdkUqL2qQT+uBboPN/pERc/J9AgDcWo6OjsT6bOds9C8G1xqzZ
	 Y5kXjU4oJYTUC7N9YaiUo3lsnnTvBdcRNbubmEP6cLvWNEzRcZA4+vACwG3jAkiptqgFp
	 ojj8EF5GvJShda/kQt7PRqLlMVxMUMjhVYzCrSEPPbWRB5CVYBIS+uA1vD0ngYWznYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7hWa2uhi2EYk8tNcOhxHKZbhpIqyIrQ+yp4i3lrhOXs=;
	b=PJvywfJnGsTr+mwKctFbkvm4TncD7CPhwAg5im/OSJ1JvZObMtwmPVK2dJW4Q59RS3kO
	 PumyCzK2dXn0wVmBNhmzRE2gD0ZT4PXn3DY7Teeb+ELgVzBTPysnAotpGiKE0qFX/hPfz
	 F9vacApbp1+dDr2SBCjhj+pqgW57+ANV5fbo4lfRuMONosPQvGaKUNNtQuwH+nTVIewbw
	 5dgtzg+M1/wsYzG35yq9MUQ2ruROXPlIpcY3p9AihPV5zuHQP72jQiLIdcs1mLgsU0tEc
	 SqSSwkbmD6zMowEe9ZRw2Jz0juVIj4DT+jkrX2U61e3vZFVCb9tt6MFXRuzBO8k4DaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvCn4cOE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64EF5606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 22:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64EF5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvCn4cOE
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cdb75699c7cso4781619a12.2
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 14:54:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796165670; cv=none;
        d=google.com; s=arc-20260327;
        b=TJceqrqGz6RFAy/RaqxlkSUlsb9K2SlhSj+zzfu7h3n2jfEhLXnn4XQkPIxbJoag03
         i1jZEurqr6EJXBWrJhhwBqQ3U1q6V33nn+AxjKuETsb36iKBnKgaSfXbFDLPbIPb4Bon
         ruBvpkXMH3HTGWyEUc1AkCsQQ+Ww+nz9VjrWDgRsWhzHP3nzTJ3PiD3jgPREHo2E676E
         WXBqYg1l3z8/24LGF2n7KldDsLQjqWnNyu0O5Z4OHJjbYTXf3Q7Ec14OmZRJQzNJuyBe
         lnmeRfQaG3FycROkV17/ZoT/EraqykpDRpiejlw9bZ1TxxNxEXH11pK7BfDnHCr/z5bg
         8Vig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7hWa2uhi2EYk8tNcOhxHKZbhpIqyIrQ+yp4i3lrhOXs=;
        fh=HYDmvlo4LaTnR0eQlD9NJq9u64hY6P46kUi6W2x61rU=;
        b=pvqvuf3Fxn1ghQKOuz71Xe0Sns6aAEz4S8kSKZ6jg2AIbEOoe+p1csatceLspDTmJI
         0CqmsXaP3K76X9fJIe6hS0q1ArNA7xoGOMird5pOlTGC/yDpXcGMUskARQHDM4T/+7y/
         bzmXqkOguMbtLdgBF4pwyUfaPP16rm4uotnVh0VBHaOqFVEupv0RwNFUUEY+yzJJyTWi
         +TefKPCsfRYHL9YZSORrvIOgP+BBrWBwdU3fu4LLoG6mNXy0noZ/7KXDj9bV+cLRMBWH
         tGIkTONkTU2xVIyiPDkpcBH3Is8UBbcyawi4sExybIKSXZxfaY5RGWYqdQydXwj6qQj8
         VKzQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796165670; x=1796770470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7hWa2uhi2EYk8tNcOhxHKZbhpIqyIrQ+yp4i3lrhOXs=;
        b=BvCn4cOEU2PdljOY4NcMI4Z/PNSJeG+AGV7d2PYyEt6YLtwg0j/j1eywhNkO7Nmgeu
         /EtysVxiqpK1kZ7Wup3OL8t3yxr084vZ4iwnPzXuLdGUoDIza8cmn1mWUYwNpU5pNqSj
         zt81xqHIUSzgqpLdIP1Fu5/B1eU8EB0dQWO8AsH3Pwm/j1+Cao2hT7x7zdbn8pgM3ALV
         WXux8tnv9wt/c0j6kyMZ7Bu35KczbNtVsjJBLEZBGSAyVRhiiRQmSiTyz2pQ6uhlHRPB
         IevRVy2874ykVi58FpDZrB/6ErZnAJkJM4QqWo5Nx//g+RJtrjUyOa8Gx8AySNhAIcoG
         Mj/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796165670; x=1796770470;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7hWa2uhi2EYk8tNcOhxHKZbhpIqyIrQ+yp4i3lrhOXs=;
        b=fZkDraPMM++tMHjyxMPzk2ILKsZ7z9TEBGffztZj02Bumz/nPUF1z+p8n//z2tV5oV
         nyKhkVJa+HWT/2cAMOmtzTs53Ju9i+FOLFEm+SHvi+S1T7oX3sho/opQ8UFkDplOcX5N
         xCVRdxuXdjK+QD9UuMsGNL8bMI5hexJ1cbq1C6klXenKYkw4WE2OBer9aQlyDjFP9U9U
         ozAD7+U54oa1xzUoA5iP9jKG2GVhdGzyASfhcSTjkuTSZNAIlWYMYe4xwT+LG8XHm+yE
         bjvciKwbWmF6d9G4CO46al4Te2XgHlZ9pyKuA42S/31BTK0k/Sb5lk6KDZkF7NJp+6BJ
         i9Vg==
X-Forwarded-Encrypted: i=1; AL+hErFzJtNTJIdXw1LpV1f1dCn8X6nrhAgvvoIy+il3L71C2i5SkufuEOS0tZ7EAB2AfQtY13ehTFU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UkIfBmpWfqw0xqE6Px2nmlaUxmFonuWUdFuXNailHKGISp2lX
	kEfN76p5hyN5H530JfQhRofTnXnyYHjKMmrYoIQRt1dnoRPcB3olGgOXkDPruyLNJA7ahY3n1EU
	VZwsuwt0TVNxkl6h8Zbv4AIo9wHh3V2Y=
X-Gm-Gg: AZFdTZeDyQ+k0xz04cixE4ck/8sBkYdd/d2PH8jba5bSK2ghSkLv8JCE+Q2Ga1L4ErT
	dnkH/CfylKkbAi71TaucVoqIQf0Ra+0kMu+uqxAv71aCgD6nQEza2QlWPrs1OWQBtm4EjM5Acrw
	uA+WsTA7uh7S6/1Bz2RP8drAo12RNdrEyxhdpFctHoRVBu+JP4aXpfOKHLzRqomlUZSrIKTujTu
	Yo4Wdv45DnvwDGxwd+69OAxQdmv7CMak6d9LJhg5+0AxrMHl46HQSh0Jxpf/wM9sWOLEtTUCm/h
	XrqTkTQ4h75dJWpBO33c1QbwxI6LsMbRP3tOrW4qzY5bvJN8f8siXenSLHYdclkbhCf8/r1QHPM
	OM0ypyIZNBS1Uf0eMk0tjjloXPykUivoQYd3Xh4WncAlLIgrMFHbw24GZSyk1pdZEJtcSug7TVl
	xjrw04yJgFOtYCNZQk/4BZwCau8SDqO95xF5SAizUzkAMUuSuxrUk2/CMA
X-Received: by 2002:a05:6a21:39b:b0:3dd:a195:fa25 with SMTP id
 adf61e73a8af0-4014ca44b53mr35590662637.74.1796165670629; Tue, 01 Dec 2026
 14:54:30 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179606760834.392646.8338794156534192538@gmail.com>
In-Reply-To: <179606760834.392646.8338794156534192538@gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Tue, 1 Dec 2026 17:54:19 -0500
X-Gm-Features: Aa3M54pwlLsF4SuCVKnA6aMVCewoCSCBCddnK83tosBftn9Y9Csa641d5BaGJDU
Message-ID: <CADvbK_fZu4_q0bTWVp+qYGWO0F4+gFsOnvfp4dzoFnG3o_2=iQ@mail.gmail.com>
Subject: Re: [PATCH net v5] sctp: fail the association when the INIT-ACK
 cannot be processed
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, Jun Yang <junvyyang@tencent.com>, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 2:45=E2=80=AFPM Kyuwon Cho <kyuwoncho18@gmail.com> =
wrote:
>
> sctp_sf_do_5_1C_ack() queues SCTP_CMD_PEER_INIT and SCTP_CMD_ASSOC_SHKEY.
> If either fails, sctp_cmd_interpreter() stops there, but the association
> stays: with the peer marked AUTH capable and asoc->shkey still NULL, a
> chunk that the peer wants authenticated, such as the ABORT built by
> close() with SO_LINGER {1, 0}, takes a reference on the NULL key:
>
>   BUG: KASAN: null-ptr-deref in sctp_auth_shkey_hold (net/sctp/auth.c:113=
)
>   Write of size 4 at addr 0000000000000018
>   Call Trace:
>    sctp_auth_shkey_hold (net/sctp/auth.c:113)
>    sctp_control_set_owner_w (net/sctp/sm_make_chunk.c:112)
>    sctp_make_abort_user (net/sctp/sm_make_chunk.c:1016)
>    sctp_close (net/sctp/socket.c:1564)
>
> Process the INIT-ACK and set up the association key directly in
> sctp_sf_do_5_1C_ack(), and abort the association with
> sctp_stop_t1_and_abort() if either step fails, as is done when the
> INIT-ACK fails verification. This also aborts when sctp_process_init()
> rejects a peer that is ASCONF capable but not AUTH capable, which used
> to drop the INIT-ACK and leave T1-init to expire. SCTP_CMD_PEER_INIT
> and SCTP_CMD_ASSOC_SHKEY have no other users, so remove them.
>
> Fixes: 1b1e0bc99474 ("sctp: add refcnt support for sh_key")
> Suggested-by: Xin Long <lucien.xin@gmail.com>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Acked-by: Xin Long <lucien.xin@gmail.com>
