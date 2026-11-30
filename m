Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796066393;
	b=tidBH/OqsEJDHPPOhF5z0178Q6wMmDtyCzLVK+9UDJBc+gvAzaQQt6dKrMSUd7aF2hHE
	 HoI3Bd1ceM/hYFWRT6Q2e871EGrUJokyOxmK+IXYEYViOTbW3heZ9suxe34sj3AyrghTN
	 CcUednkYqMvxBhtm8YB8EY0gseoz5ZGmZ5W4GzxtCfhTOCmmAJIOEl2Lv3iYz85EpSe3N
	 LPq8f4UN9R2/4wwU9nNm9VUd+ffNv7m7haHzsb5kHwGbsu6iWHpmnuDUhWD2fRbOj1+lI
	 fTfqDcFo2v6hDiXiYTmym6ukWa2hCaro7RyslQEefMepQfTAcgWkKY2JtQUVESGEM/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Yj3C0x7lTCPqNLBF6+j8cxLSq2byE1o4ZB4wsRCdtJo=;
	b=cl08zzGXWVxIPIBkgEBSfZ/NQvQCyeSpT3XXjj1/G90XA30zitQ9I8kD2v9Kv/jqwqOl
	 F8jI1x8lbVmPqiZDOrPeYCf7FUlAjf0ziV9YzbkaLfefX/Ff537zcyY4FwrVWbFjfxz+V
	 qRRDVVbb7Ff9qpGvw8nEGv8oaWwf7boki1zgDUFgSZ9KKStMcpQKsbAGvUTZiVn4MFnW3
	 4KeTRU5fISQ1PW/6X7oQPFhXyco0rAROSNdz6mtjEYiTksA+EMIJo17E+gTHEZPvEud1c
	 3TedMRXG7HeMQu7lyvnuT9iYN4fORklQkt/sppoGRD7TBEcgivfVbjo3dZh/nqp8IFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Smgn+Ks0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95244606A320
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95244606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Smgn+Ks0
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8d2d4cdb478so1664042b3a.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:19:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796066392; cv=none;
        d=google.com; s=arc-20260327;
        b=BGgSUF98V/eNBsQ4SIqRYGCe/vK+IhP8b7vLjPANHobB3U7VIjCgo57ermDodM6XII
         MB7yNurfcoyhV2We4TMi7R/ZpW6bVmtlYXuqsvF1Rg2pNzwBafbHyfBovk1lfkh5LQ1U
         ETRVrwe8uY/WKozTTb8w+cgJX/KLXL/tNoYL8/i1eq8xHGNtK7pkSWgmIaFq7Ar0nDwi
         6xNw5my8Iyj1bJMzKq8aOKR7xIOzSHfxybr8A8/QNq0bnW6+9js2w5lAsP87tFZKje28
         Xlof2NhlaKRwVcR1tqsT29Q3NufUp2QsBtHXaAVjhd/MSuiSXPTYX43b4GqFqM6mCEjI
         60mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Yj3C0x7lTCPqNLBF6+j8cxLSq2byE1o4ZB4wsRCdtJo=;
        fh=G3dBBLwHHoJVzi4uV3XJAjY/AFwbTT9X0MQYHPrjSYg=;
        b=hYkdVutmLBYY1VnC0cF9Dd7ovjJwqEW/9tFpA8GQhpbQQJMGW1mi2u8SoyVz1/2jHz
         7nS8CqMzJyWbhyc7KGW6/C2GZPUjsc1CTzMyMdkUHMhWGPIhbi9AvbNvORbihDOfjx4w
         iDM6/K6HJZqDovfkBJy3NrbnNVHpSMu1GmQRHqAHFTtxwLKaHJ6tSzys2cHon51kPQXN
         5tZRDtut3Tty/ZPV/7Xml2mqwxQvTgTtYwQI22v6cFld91BzBuNrx1PrC02k8+lEQ2lN
         PXP8Ez8MPMtpLtyjc1X6yci0fHws3hfUPsENappwcylpA9i0FGNQVHq061G3musDWOkA
         KrOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796066392; x=1796671192; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yj3C0x7lTCPqNLBF6+j8cxLSq2byE1o4ZB4wsRCdtJo=;
        b=Smgn+Ks0Un+F/fg5c7TgJ0iIfjbUJokGBKNrS+RFTDDKsUk8J9I8KeFg+4j4LGU970
         2VcR21Vst2Y5egF1oi/tKcvSyejyFiQ/GhU8gXn/RzFSkQNww73cjmv9ylF3z5Utk2t2
         O4mdMYC5fnhO9l3JT6Wam87MwWcNLtXgBCRjIrhN/LpcfSwsf4pqpwa14y2G5OURlHBH
         zkkTWF16ZqWUKA0wNp8Fwv77VudTpv7nyhhwkOLSi3uWAHAlKUsaVwZsXY4mlm0Mn3tU
         ahybzCzygOfvPdI3LJdSw/LRJBg3OeYTo+dvLkTuTL5U6XztJtXno2TNngvwgKs3nxGI
         SRcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066392; x=1796671192;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yj3C0x7lTCPqNLBF6+j8cxLSq2byE1o4ZB4wsRCdtJo=;
        b=wSQokoOjBrUbrc1P44nrCgPRwT+DLa8yTDymheUybc02wxOaGyPNHGqaODQLQc+8mQ
         Dlbtmc/4nmzlxB/a+k+hitxHsPtIBPi11T2c6wzSfwyUQrJhOejy5aJRHsd2SUW/5rTl
         hLNUUE5VMsIBJVGYgP4a+WubZ9FaL0XguNuxdVhXFDMqON049Yiyx4gIBJtNX9MBeTg0
         8IFtkIYN6Ql0HFoUjAGUSKWExNYJcCbuDpkFf1FF79pCOEHegNlhV5kWNlRzKGndU6bA
         eOWgA3pB7xLdFwYaeAJvfCsvD4efrlwDVikSwgzeUZZmS9Jh6bldF9LWs9YHycKYt3qK
         b9Ow==
X-Forwarded-Encrypted: i=1; AL+hErF/dcJu54eImclFXbMRGxG5jHuahnDJsOzuF4lijfjk4ZkL1ZwygZC47szi5YVAWYlE474vZUo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9q5zG3NeAyqaXTSRmhi8qaOsVLGUP3aL0ipLWcSv0VbizeJH2S
	OOQUIeYZRo/KB+XH/6HD6EIHZWlcZ6N7cZq3LqTYcHtF9v30yDMJ+KXbewylb+UAxMN4VXCviLZ
	Nqaqt0XXnSxC80DHec+bWnGge+gTLTEQ=
X-Gm-Gg: AZFdTZcETpDPyay4dYGPV4rvSCuRx555n9/mWGwHd8E+nhirW6e/I29wAwuJETYsCGG
	IrFJUFOpvOxlSO5vhEuxJqwjoKgCqmbJdIP2eEaVCRYrHG2HaLU0Y4MIY/ZRKPoIfUa8SuPBeT8
	a5SEVFLftgjtggECWyT3G7fxHHtufOhKdNDErdb2fsGm+qP0hYQFvM+m765VGSlF4bzn07qyAEr
	v2OpqUFMFPaPX2NJuiQdIWVQiFNiU/SMuNXm1xR9LUSdK+BeMnYPU5P4k94CD3QnteVX7KYsNy6
	BWicRLaHGn84DdwPXbrDBoyMLzPc7PANRCTveorDEqJefsybbkOUOvW80PHO21DTKp1vdyV9/Mj
	0RojYagKr2UrPwGAE18IOec6clTwiIJCst/a5x6MANTd5oiU/KNoqpIC9cElyISFxQhzOptzsrN
	DDphLVCMXVZ6aa12+3SIq2YAWzTR67QmabwEpS
X-Received: by 2002:a05:6a00:ad05:b0:8c4:dd9f:1060 with SMTP id
 d2e1a72fcca58-8c87daf38aemr33851441b3a.54.1796066391800; Mon, 30 Nov 2026
 11:19:51 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795572890.git.kyuwoncho18@gmail.com> <5d2a09ae8d660d10091942d426c0c8f1f82c1705.1795572890.git.kyuwoncho18@gmail.com>
In-Reply-To: <5d2a09ae8d660d10091942d426c0c8f1f82c1705.1795572890.git.kyuwoncho18@gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 30 Nov 2026 14:19:39 -0500
X-Gm-Features: Aa3M54rPWa_QsBDozUoJ7e2kQ1v8-QtDrAstZQSgegyRXZFWLJBTh86bp5lmlBI
Message-ID: <CADvbK_f36Xbdv-ybXLH2Dz-_sk=YSk1htLncSP0g2k5NpZCzeQ@mail.gmail.com>
Subject: Re: [PATCH net v4 1/1] sctp: fail the association when the INIT-ACK
 cannot be processed
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, Jun Yang <junvyyang@tencent.com>, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 9:36=E2=80=AFPM Kyuwon Cho <kyuwoncho18@gmail.com> =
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
> Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
> ---
>  net/sctp/sm_statefuns.c | 16 ++++++++++------
>  1 file changed, 10 insertions(+), 6 deletions(-)
>
> diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
> index fd9f94c12d42..206fa0b6cd4b 100644
> --- a/net/sctp/sm_statefuns.c
> +++ b/net/sctp/sm_statefuns.c
> @@ -605,9 +605,11 @@ enum sctp_disposition sctp_sf_do_5_1C_ack(struct net=
 *net,
>
>         if (!sctp_process_init((struct sctp_association *)asoc, chunk,
>                                sctp_source(chunk), initchunk, GFP_ATOMIC)=
) {
> -               sctp_add_cmd_sf(commands, SCTP_CMD_INIT_FAILED,
> -                               SCTP_PERR(SCTP_ERROR_NO_RESOURCE));
> -               return SCTP_DISPOSITION_CONSUME;
> +               if (err_chunk)
> +                       sctp_chunk_free(err_chunk);
> +               return sctp_stop_t1_and_abort(net, commands,
> +                                             SCTP_ERROR_NO_RESOURCE, ENO=
MEM,
> +                                             asoc, chunk->transport);
>         }
>
>         /* SCTP-AUTH: generate the association shared keys so that
> @@ -615,9 +617,11 @@ enum sctp_disposition sctp_sf_do_5_1C_ack(struct net=
 *net,
>          */
>         if (sctp_auth_asoc_init_active_key((struct sctp_association *)aso=
c,
>                                            GFP_ATOMIC)) {
> -               sctp_add_cmd_sf(commands, SCTP_CMD_INIT_FAILED,
> -                               SCTP_PERR(SCTP_ERROR_NO_RESOURCE));
> -               return SCTP_DISPOSITION_CONSUME;
> +               if (err_chunk)
> +                       sctp_chunk_free(err_chunk);
> +               return sctp_stop_t1_and_abort(net, commands,
> +                                             SCTP_ERROR_NO_RESOURCE, ENO=
MEM,
> +                                             asoc, chunk->transport);
>         }
>
>         /* Reset init error count upon receipt of INIT-ACK.  */
> --
> 2.43.0
>

Interesting, I don't see this patch show up in the Clashiko review:

https://netdev-ai.bots.linux.dev/sashiko/

Maybe you should review the 0/1 cover and repost?

Thanks.
