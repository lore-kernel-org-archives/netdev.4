Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796659917;
	b=qBUK9zFyZv4xWziXxcorAP5M1O6BEl8e19QUtMPTtc5ByK1pF8BoikFIeWCBfA/C1NtU
	 WWayoZoq4FyNzFMZoqtGuHF8HBP5hh+QhHhKXLOXZnpvY/DjVaYUQaDHS6RNa3vL3JV+2
	 1WJlNgU7usk+fga3VLilsf+scS7bPmq+KgMruyR4e2KlbBcAFh6FiDrYIh6uuQoMqV2hg
	 UEUU6ZAZGQOlDDMXkTfhbtDo1WrB5HtnPic+i9bEIN0Eihh6AM/BXl62EpeSYQy/oD+R7
	 Bs3rc1kbYQNVWV3aWdbMlgxIiXcFELOUUSWyRlqn2RtlJE8DQ6V+2McdxdMnr7okuKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dYtzk1kQGoFVuPme87msDkmzeuB2Gxp4ijJ5Zhjilmc=;
	b=UsaJpLtv7QTlcRpH2EWp5agyHBEGGZ7IoPhkUzUUzzi058ZC7KHo0WwK0MHxFPrvWEXS
	 mTV3b7/FsxBksTDwCKMr8Hsf2+2PUrU3HvrPr3h5wZLsQBXWbw6AUAm9f6t3MCjUua45q
	 CI8Lmk3diB5mdkCojZ2fllWx+m56jhdCogRPzmwZgfKW/Cocw1qMpHEFSkcsoXGlqd/G6
	 TmRih+u23/27zg54+HAwk4EU7Z7ed6oZn20MWkOu1IC3cE8DPDT+x1xSHB1wnxHWXS81C
	 BkjeMODKiW9GwFaJfF938moaaJ93y/jI7VNwcxgTzpfF0V9Xl6tnLeBcYg2gYMizlcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JX4+nvUF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06C41606FC73
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 16:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06C41606FC73
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JX4+nvUF
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so1465951b3a.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 08:11:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796659916; cv=none;
        d=google.com; s=arc-20260327;
        b=LU1pH2DQrrFaaC/24BrP9pk8e8vqZdVh2HCpdtAoAdlOQUb6fe6u4U2jH9ElcT040+
         9KtgwJ28onpEO2Hfd+JONO1g296iTsh/q3iA6kLhSbXx76gX6kTeRbi+GtzI20NI2XH/
         MIq40Chz/NJIOH8euHOFHJc38/oz3YXawe9/1rXac6OdwbliisUVEAWWao3XDR8pncl4
         tbyBTu42CnGKxC2//OunTopunJYRK63i8n8AGZuYo+H5BzOvEAHJSZZGqdWd8IY5UKKg
         KK/XeQh6HDH4t50c5bcO6TX2RvcZxe2xj/BRbJpZc5doi1J228ODPAA1Noc+f2HFCJtt
         NmfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dYtzk1kQGoFVuPme87msDkmzeuB2Gxp4ijJ5Zhjilmc=;
        fh=hjxvJjUk07rpl9rVR5MngXmCDWaMvF5tl5ZCBzwErts=;
        b=QOaleWOV7KEEYujkoJTZvPf9+EAa3h6P5Y5dmrn7UFlgLu4B1oj5RlhpyvNQuE1YWw
         u/LLdM6QoeqTa72utRvoPtF8jJk5XLgvTFz4u8VaBrq5SssS5ZnkIaF18qSP7ubEyRzV
         qj6QLvFauA3hZ+/K/TdzH9kIOFEP/tKoSYSKw7//EW9vf4phliAlj5Tp8drpeAGycOd0
         dML1MNIEqsqG8duXS29NxtCM3FxSkSkgt8/a1JuE1D5L/DCD3gkB8oy0QLkIxugYklIw
         l+6mzlV+USaoNU9G7Mi4Pz0Xq2wzBgJlTJu+kDhch3eGSlBx1X5NE6RRcvy3lO7ILaGp
         kfMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659916; x=1797264716; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dYtzk1kQGoFVuPme87msDkmzeuB2Gxp4ijJ5Zhjilmc=;
        b=JX4+nvUF3k+CG2iholSmYwGZ6vBd1MQoB91skn+mRIZnEt7jn/yuIIrwWzyLNOwJah
         NZHrWwWBTfVTzijk6++mEqZ7AWKFTh4gw5mvxeFqt8NQe9DnT9HhsSHPMaI+9ux356Ls
         K0q+wmI2AjfJljB6O3FFxWYgeOrZHZxG/vwUXlXUstWEeCd+Gd/LAvQTp+zdo8PdK5cD
         OKLbtVcNeMOOl0WWx+7EuIYkLmf26pQrABNkH5lP7MgWRCnL1I44OZVpyMEn7kLGnN6X
         Ymb/vfTHQJyahvhe6kd7p6jBVawBREBYgeEZ0xhN4CPO5nvY8M3EEvV1epLvwwVWtdDS
         slKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659916; x=1797264716;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dYtzk1kQGoFVuPme87msDkmzeuB2Gxp4ijJ5Zhjilmc=;
        b=bb1vdUgJKqARBXtomqqK+gK1XPSCWrWMaVm4FCs4T8MBdbERmowE8ZgfZ8cO7OHLSf
         vSjpi7D44HDMM6iPt2riVCc4IukL3AojDpo8TQyXE/rS0rkK0Hp61psXrmO32q9MdnQg
         T2/vBTHAcN2hL86jZeT+tIH49jel4kt9SMqaIkA6VqgGt23LLqkkMTnzcA9yKGxht/h9
         mfeoyTQsarhDfMsrhaVeThNhMF4b3UK9a7p93hU66U4cds8kKRrEdoyFMCP6cOHnVnvu
         pQvEz2tsDnrf+N9xui+PpxKrbo4J6k3R9OeqHxEomS1MgZSPsja0tp3DevXb4LUY5s7n
         e40Q==
X-Forwarded-Encrypted: i=1; AL+hErGELc/6Nxh5UKgIs8BjgagYROIbo/Af3zlMhM8ik/N3UU6T8HZM2ldChSo6aT12Y5lazmYGsPw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFH8Z/Zeo3lfbU2XF4R+r+jy7612eMmBIBCRLwHIZG7Wviq67QY
	zQ/7WcVzK9fdi0qBgKJvkn/eebvwSkIM6rexiymIQwlbgZkWggJibWRDfFVim3nGIyIkuN7d1TR
	6gyQl6VlrRbcYE0ScuBUqWicbZlDE0WI=
X-Gm-Gg: AZFdTZd3wNPCKkiPDo8Md/GwRseSTmd7VlMk2odvvk9W9Gp2w0n70KcxUKG1K/EvVXV
	QBIR3HGi240W1AMWycHvAVW514DyawsPIkZ4TNTOUyDIWAFT/CZEswMKgTS2/qCJpm5Fh8l+sCb
	AfUQY1m7jyYENGvUJnNf8Y2JwdG/RTn2n6e7VVsc5TZ/AoCUKu8a8AfRMqjjcX0uQq0GyuLWNpc
	tPD5qiJdLaruLHWuv6yOJEWgaZHqaQeWgu0Z3F3KarhLwHeWxZJm+vjZN3fB9MKdfiqYZcxUXhI
	+B8SYw8AnaRulE+QR/ygQRRjPVoS7ozrS/uTybxcYs1D6nTR1GZnZW5uizGvmlQ+FWA71s/JCIG
	CIeSY6qIpdYA0GyCLPJQOHdvfe+llbGgbCtxpZVdUVdw4WjLi/F0YRU+u4Q5D5Or6qbN+otaLkU
	CDaH4tbcheKNg7x9Klgouzd8tTR1ANiBiGyLNh
X-Received: by 2002:a17:90b:2dc3:b0:3a6:f1d2:57f8 with SMTP id
 98e67ed59e1d1-3b5e0537a71mr9280542a91.2.1796659916078; Mon, 07 Dec 2026
 08:11:56 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202165010.50048-1-bugs@stellman-greene.com>
In-Reply-To: <20261202165010.50048-1-bugs@stellman-greene.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 7 Dec 2026 11:11:42 -0500
X-Gm-Features: Aa3M54qmKmoBo8i7W2jjUJQf3JODOGtplDWIRTkU0iqoRjcN4ssAg0FOkLaRwUw
Message-ID: <CADvbK_fvg4J1C4JEothfZBFDpKRtb2iSnTOGkw+a4_1k0K3w_Q@mail.gmail.com>
Subject: Re: [PATCH net] sctp: validate the Unrecognized Chunk cause length
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:50=E2=80=AFAM Andrew Stellman
<bugs@stellman-greene.com> wrote:
>
> From: Andrew Stellman <astellman@stellman-greene.com>
>
> sctp_cmd_process_operr() reads the chunk type inside an Unrecognized
> Chunk cause without checking the cause length. A 4-byte cause passes
> sctp_walk_errors(), so the type byte is read from past the cause. In
> the case run, it comes from an ASCONF chunk bundled after the 8-byte
> ERROR chunk, and asconf_capable is cleared.
>
> Check that the cause holds a chunk header before reading its type. A
> short cause no longer disables ASCONF.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> Tested only on net-next 19c484e12ed2 in arm64 QEMU with KASAN, with a
> debug print added and an injected ERROR chunk: asconf_capable changed
> from 1 to 0 without the fix and stayed 1 with it.
> Found with Quality Playbook
> (https://github.com/andrewstellman/quality-playbook) running Claude Opus
> 5; the fix was drafted with OpenAI GPT-6 (Codex).
> A reproducer is available on request.
>
>  net/sctp/sm_sideeffect.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/net/sctp/sm_sideeffect.c b/net/sctp/sm_sideeffect.c
> index 35f540fb15fc..e9c77577dc0c 100644
> --- a/net/sctp/sm_sideeffect.c
> +++ b/net/sctp/sm_sideeffect.c
> @@ -997,6 +997,10 @@ static void sctp_cmd_process_operr(struct sctp_cmd_s=
eq *cmds,
>                 {
>                         struct sctp_chunkhdr *unk_chunk_hdr;
>
> +                       if (ntohs(err_hdr->length) <
> +                           sizeof(*err_hdr) + sizeof(*unk_chunk_hdr))
> +                               break;
> +
>                         unk_chunk_hdr =3D (struct sctp_chunkhdr *)(err_hd=
r + 1);
>                         switch (unk_chunk_hdr->type) {
>                         /* ADDIP 4.1 A9) If the peer responds to an ASCON=
F with
> --
> 2.53.0
>

Acked-by: Xin Long <lucien.xin@gmail.com>
