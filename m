Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796661440;
	b=b5Arwg4j9743HiFtEeAxPm+rxMCamIrt01GCDO/ZVw/JfuUVlWRKvpz8MEtUnyvqDn+X
	 S7nh+vxErEYwHvgc6T9smbOJ3h6b2LE7SAyCGXCTb23AtVMSr3X7w4y+LwLXFC3QiZjJi
	 7Dw4Z4wjcjjGhtMBQ/o+sdpW8+q4Z7PlYMAxCr5uLM8d161nk4kb9RoKLcKoFzGmxxJSg
	 JExNmYh9UyEXBmHAkfW1NFbdx15tfM/nR+rY2Tkv5PT7w6d1eXkLQb7KGKX15IhD6usMr
	 +IWkJk8f10WsCq3gk+//7wBGpEylsyKkXCJ73L2KLz0cRIkck26JGc67n+AoXaIvJVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4RnfqiggJ8Nl3iWCSwP7NeMKyUq0hX+yuZ2PtE5m4F8=;
	b=bdLYUYz5HX8oUxVq5YRrL05A2jBLCcs8hhTyvfnKVrg+EseQomWkGFxDJtJU51I72Dv+
	 MIF39LQy0/+YheQFLFbFWt4G3gYE9HNf4MNP912nExLX+BsF0Md8eu/+VyZKJMS4nmDBl
	 y0ZzaS9JxebMhEArXW6e2+SCvIDYg5DVkYXXgRNBEKdf3AxFSsTPPb0KJnT2YBRx8Nfmj
	 WQMt2JMSScPGFYuME2G8DO+Z5/sRPsfJCw9w0I9O0XutkXrYDgTZtkHXwwHZWupsCIPPP
	 9VEqoFPJpE+3U+zCcrHZHx7HtLjtAS/7Ads7Lx0U0JEvyPshId59UPDA5R/vua9vGXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdWOjRjz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2334A606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 16:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2334A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdWOjRjz
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce14f644f55so526384a12.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 08:37:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796661439; cv=none;
        d=google.com; s=arc-20260327;
        b=QkHYAtGxJ5rZvUO6stqilalwlH0J2SR4ASLpMV3RTqtt011+vu3xIkUfvEkNzivdcA
         2Vu2G2PgdfNf2Y+helNduRXDIxvu54Ks/E+Bfb587N0uwl1AqnJGLVequa4K+3zGLHJa
         uRaGo459YWkgJCEpf+G7gEQjvU70zd/tc9gLZnMyIQ4lZiKxs74CZvDYLooQ0HXtS9BJ
         F/+fzSfznhZYKfEtOmkvsnatdVviGIp1NeBeFG6SJBhYKSE1dF4cOjc0AEhK//OWzC27
         9bbqvPPyWAza4+jhvy8SwhhjZDZGuuewKhfBC4ftfGvYMkdzqnHqZItot7QAdzwHoOnv
         zNbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4RnfqiggJ8Nl3iWCSwP7NeMKyUq0hX+yuZ2PtE5m4F8=;
        fh=xy5SVjWsfZoHFMzcdGVEpdtl+/2MJcoCVNKzRIzbRt4=;
        b=sUPg1NTeDNR9FIpfSlwxSg/oWDt1JW3IFQsrHnx1YVsjYzpvze0vR8xDyyzXhO+JV5
         ILHb+x31FNzj6qj1PN0IbVZgeiv00EI7KQBUSCQrJLBIoo5m5soHoXUPs100vAlYzJxO
         rYXSiH8YZm5aAR8B9sYUWTWpjUeBuVxMtb2WkjT3yKnOTnLVdXWHCvkxn/M/SljDvwyz
         n0E76dtr8A79wUIVAeMMpy+nM0pGfWGRDgExwaoZNctUspmBYyFjbhQBxDZPF0BMhYpV
         3sZoL65SqPJhJZFsTxaXJOOTVH5mOawx0/enPY0fcfTvA49rY/oj4leve37cMHAWr1Mg
         mADg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796661439; x=1797266239; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4RnfqiggJ8Nl3iWCSwP7NeMKyUq0hX+yuZ2PtE5m4F8=;
        b=TdWOjRjzG/e8J39kL0cT9cmS/cy8ASQzw1UMWzvfDvt6AxxP7pstTphI0xE5JIjn5O
         X8QB4DQ6JxL0qCPV+YX1EI+1N4zsJRqtebFQbsgWhT+qc0QqA6b9Jm6PQ+X708C1wKHA
         mKucGdqWLWCDy6QLxUr7hgFJZwJ/MRY3OsdDgNfoRqkTm1CV3wPScljo+OFWgRDVe8TP
         9ZrxgeIRvRgWpWR0L8YPbkD7JtoeAJ/xkHscOwQkKV8EY16jKyVKnoKqES18VR8XY+v+
         noqoSucLG41swoSKWBJFRE7keDoJWhv64sNCpWGABNhRN1xI/02LS/C8AguAuRQbOlMY
         Ty/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796661439; x=1797266239;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4RnfqiggJ8Nl3iWCSwP7NeMKyUq0hX+yuZ2PtE5m4F8=;
        b=YLBHWVmZJzq9ev5bGIht0ntBMfMNHl0JWG4mo2wRbf0vDU+fcCUDaDtRfQcBpXAl5F
         DQbC9e1VubosuvqjXLLczOZWgNtW8JvCw3V2EDQXZewQIUqilXwu5yrg2EQz00MejfZI
         75yI+xDrZUxgZe31Ni7NOrdRnxgVrrJz7x1AsWKvT+R0f6BcPwwInKzsESZa/znVqVER
         b3r7qniOAUZdRdWWmCXCaZ9p4gc9ukR/kFA4tmey+mQ18cdCOBuBrHxssFzArfbkNI0Y
         SbgVu1KrtDxfF0ydUko9g6eawrhddPUhZjA+5hEUOj8Rw0zp08slWI6AgoEPrS7cjD0F
         RDkg==
X-Forwarded-Encrypted: i=1; AL+hErHs2Kzy2HIBZ2GW/3tNhhCaNnjrEhZOwC8FV9NHiPpwS6brodcC1SCgvkRYg8+HLY1N1vw6VPE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EmtEoup4Nisi2sCOY5/8PLOxAkU9vTvVoQS8DcrsJ6sgbbwgZ
	KJ9NMOHcw71eWdK2Ve5q1f6x+0Qf9t05YWW0S3xN4iy2YqATK4KRjA9DUR67A/auX5jq4o1+DB2
	qW+TGFtJ0yHI7FPKMnOiXvi92l4jUiHM=
X-Gm-Gg: AZFdTZc52HDiy3XSlLh2PITt9Me7eZ94lNpSzWgls1HKoQ+qgtJaHNZF69TJbLlwFMZ
	Ugyskm9/koavxGaZ2gl82SZP+81MEHyvVz5BaquNqvc4WV1wRC6Wd0/fSLL45VDjX2Jm10mJt8l
	SeUiqez4H4KE8DYnKtPrEIVMK8beF3BQaBgjlXZjwnhPodVb78Acr2Migy2LwLOsoMmpjsE+mjB
	Q1MtxmTLO6Ls2gW8tIArG2+mdVYF7rTTn7xzlJRTIqNLG6UJpr7bh7AaCZZTN3atwrR8ylf4c22
	vpJbJASJt/jCU/lrTRzyXtWIzG1IgzHb+nZpxbT9ZOh4/1oEVP4BLVykkPF9AW2zbxJDut7FFIv
	4NvuyfysyxEN56SyGrviFwSaPlUNeH2C53tE/OaqVKrE7h5u18J43prFVXL+4hqyJt9AHtPAh6p
	Fc+ktmjhW+SfPNJPyc+QT25SRf9XeD6uMmT9lh
X-Received: by 2002:a05:6a20:2585:b0:400:78ff:badc with SMTP id
 adf61e73a8af0-41561b3221cmr12318661637.47.1796661439262; Mon, 07 Dec 2026
 08:37:19 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179634185399.673697.10672277502364413487@skku.edu>
In-Reply-To: <179634185399.673697.10672277502364413487@skku.edu>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 7 Dec 2026 11:37:07 -0500
X-Gm-Features: Aa3M54r6q31kNNJ3UNOAveAt7S0SWMlfg_Vis8WhAulSvvPz4q9scNsVIr0MrvU
Message-ID: <CADvbK_dJLdrymUmumqMa0o7v-DasEywLtg1nSahu22O0jYKAJQ@mail.gmail.com>
Subject: Re: [PATCH net] sctp: use GFP_ATOMIC for ASCONF primitives
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Michio Honda <micchie@sfc.wide.ad.jp>, linux-sctp@vger.kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 12:10=E2=80=AFAM Kyuwon Cho <kyuwon.cho@skku.edu> wr=
ote:
>
> The auto-ASCONF address work queue invokes sctp_primitive_ASCONF() from i=
ts
> timer while holding the address work queue and socket spinlocks.  The
> generated primitive wrapper passes GFP_KERNEL to sctp_do_sm(), so transmi=
t
> allocation can enter reclaim from softirq context:
>
>   BUG: sleeping function called from invalid context at
>     include/linux/sched/mm.h:322
>   Call Trace:
>    <IRQ>
>    __alloc_skb (net/core/skbuff.c:705)
>    sctp_packet_transmit (net/sctp/output.c:604)
>    sctp_outq_flush (net/sctp/outqueue.c:1177 net/sctp/outqueue.c:1225)
>    sctp_do_sm (net/sctp/sm_sideeffect.c:1826 net/sctp/sm_sideeffect.c:121=
1)
>    sctp_primitive_ASCONF (net/sctp/primitive.c:198)
>    sctp_send_asconf_add_ip (net/sctp/socket.c:695)
>    sctp_addr_wq_timeout_handler (net/sctp/protocol.c:648)
>
> Use GFP_ATOMIC for the ASCONF primitive.  Keep GFP_KERNEL for the other
> primitive wrappers, which are not called by this timer path.
>
> Fixes: 9f7d653b67ae ("sctp: Add Auto-ASCONF support (core).")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> This issue was found by an LLM-guided test generator used in our research=
 prototype.
> A reproducer is available on request.
>
>  net/sctp/primitive.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/net/sctp/primitive.c b/net/sctp/primitive.c
> index 782d673c3fba..fb35db712202 100644
> --- a/net/sctp/primitive.c
> +++ b/net/sctp/primitive.c
> @@ -48,7 +48,8 @@ int sctp_primitive_ ## name(struct net *net, struct sct=
p_association *asoc, \
>         ep =3D asoc ? asoc->ep : NULL; \
>         \
>         error =3D sctp_do_sm(net, event_type, subtype, state, ep, asoc,  =
 \
> -                          arg, GFP_KERNEL); \
> +                          arg, SCTP_PRIMITIVE_ ## name =3D=3D SCTP_PRIMI=
TIVE_ASCONF ? \
> +                          GFP_ATOMIC : GFP_KERNEL); \
>         return error; \
>  }
>
> --
> 2.43.0
>

The better option is to pass gfp to sctp_primitive_ ## name(), but it's too=
 much
change, and should go to net-next.git

Acked-by: Xin Long <lucien.xin@gmail.com>
