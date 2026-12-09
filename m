Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796852995;
	b=WlDEW3MmjjFlMMgb8o8OpvNC7nQh8zvQnarVU35/Szo5oS8zLoNVSInFPUdI9xHyflC1
	 ux38bsnoEtIy6dfNhn+Qd5lhDX505cuD3HMfX2xa8v56qmvGBeq+nB75x8yZLhw46W9ec
	 FcS6PnSCYabbt2iK79uucyMUKZ+nIifdOt9wqgSOa+xjWBg32l0gaEGX3LslVQiuLnQEv
	 7I5Oh4D4idYNuIWuhpt5lH0fqOwleFX93D1WlLLisulLagWkL338bqtqlyVUzEDdjBdjQ
	 T//41w2ENEtDQJtnzmxFPHBycwenraMaatwwXE+qkL7TInzo9HoSPoH++IHaKKKNI0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=KXSB4PeTBM6vBV0D3QdntZWBojv/mBAaVnpaAgbbF6c=;
	b=3Hj4x86QuBLxpF/mRmyRwPvZekuQGS3kRQTK0uvg/N7BgePcNxXZT/sqRxvcBadVPki8
	 /LT7kXCpvztRAzESaqM+XaGAt9bxHVm9ss+QGVGLDU3O5GCYdeEQ5LymmtF4jPS+4VSFv
	 vtPjij39XHUM8Ac9jOJ/RIaGEHjovCMGWRb/xutFJ/QWCiyDomFPu4c80pZG3o7dueJiQ
	 IK7evqoAOnbQQm5i4rUc1mHW7s5dPH9ts5opK6GgaqdvHKLW7zue3kYSLLEeqiHK/LD/d
	 9c8giECgIoCDEZSmDFpDUVAXgkklHNa7HYCREoE+Lh5rnmb0gfEkSLdzIElS+aqRNlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=JOGfCDVA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B20606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 21:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59B20606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=JOGfCDVA
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-99071945aa7so640399241.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 13:49:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796852993; cv=none;
        d=google.com; s=arc-20260327;
        b=hMzMPIZr9D+DA0Tji1CvVaRCZq7Q5SdqqdK8Y77WAQQ4bvThshLhpD9cDu8xKMVcWg
         pmlhnnX84DbrWCVw4zfU3eOw7lz/5jBohHc+MXViS/NYzvKikcNcRhQq9JfMX5GVOP8h
         4C/vOd+A3EilUDmQlBBV8fO4ienGWWicikSWpywAzq36vdeJ7I9FI+w1sjX2WyX2is79
         /KxKNaOWjlgJPdjhtbe9jpXJml/qIawB7FBv9De9pylqqaZQ1eMi6HV2YAW1OLa3mN4A
         2AByHSJRN0uRBqmMP0cK7xjZddaWwcfky5OtH6QAipAXC4bC+imaeAMZecyQZkFsjBQ+
         W9/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KXSB4PeTBM6vBV0D3QdntZWBojv/mBAaVnpaAgbbF6c=;
        fh=PpPM/s/A9qoh09ptmgNUkdzEyTiY8sShzzbJu2l/L3o=;
        b=dMCC8HzyZnYtC+Sf6ThQd7VfjF27tU+RXwOHZmpGpFRNA0etKuyp5K+BprNkIAK6iA
         guT4gwFOpiJJ/iykmq5+q2InHf+my6gBgr9RP1FkwOzWefepvmfRrpWGx3H66CHyIDL2
         /WNiUMgXeygkNHCnGW7X8wICLCYUdR9WhcwEoICfQxTxCAuY4yVh0jG/oiqX5lXQdd5Q
         ENPQQjoxBCUBz4XGX4T4bB1PLr6pSZvEbQDoAkC8lxjGb2x4itFOPP7vZGiipsLLOeok
         eyON4xAFWKcP9yFfHgaKlduOSfGJFvhCorvizFmMM1/VhPg9ooHK6ZqhUnSKWKkPJHgb
         XFYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796852993; x=1797457793; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KXSB4PeTBM6vBV0D3QdntZWBojv/mBAaVnpaAgbbF6c=;
        b=JOGfCDVACZBq5vdiy836Zi9vJMq44+t95I1IRSnzBN/j7Yh6tSZQ+Q41hzioy9glcs
         f/iYHLLl9B1I5GiA87xKRCv8h0gssQ3VcxABlYh0pgLpaRSi+CDkUWLPgo8USdb3Ky6V
         rK0NKe1MoZDpswq/dFge/G75nf7wt55nHfIPYt7IfdeAqqYvtEwBDjOJSByIUXvCcBEE
         jzzdI2PE7sihZBJwd/aVbMTInP4dw5pqzDb2Abp2HIF3bE2HHnoKjbfQK9cxTVQ6fmcm
         cv2cgOKgP7sXlHC/2J6e2LBO4gRf5tUfg/ub/tnnt51hRGcmLuhcXDK4h9CWzLns5I8Z
         JoTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852993; x=1797457793;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KXSB4PeTBM6vBV0D3QdntZWBojv/mBAaVnpaAgbbF6c=;
        b=WmWfnr4K3b4V/UmggTC5hQ5GLvaK3hU+WbtmoRKLF/bXG8h/lCtD5BlXlN/5WF0wvt
         /9A7xXBdBMkIi/xZl3iwYHh8KEKXMgNr2Lm2zdK95kax88kh51jLXm3cc1azVgnWvaL2
         kqDV2CafomiPi8SPlfY1lxJp58NHr9ViQK5jtwpmqDwNEdsajBuVHsLZids8ZJqRSrrY
         ND8X4KUkILy2au+Xdn09NZFjqY/Zk3u7SJB1mJjSpyaMODGNRCAK5V7nyKMySCC0c0zY
         2xA63ti4SsrExPEXhfEcUANbGCcsKyuyaMwwAvvWMsLWZ5thSKh0K3KCCLpT834r+JxN
         2flg==
X-Gm-Message-State: AB4q+uE5kKWNz6Fipmpby2Ba/Zecp/M1XdsV4Qe8p2ro24oUfcfbVD5i
	AD7/Gg3Lc2ffvrEx/7qiDQbbljeOSP22Bme7fjigBuJERE0auzLatKYAJROnQ6A7zDfdMm/E5ZY
	wMzN9t5qDD+z652GcCvZ0oAvje4ID4zHHQery6QIskw==
X-Gm-Gg: AZFdTZe+ba9n4YUgfFsGbzIy2diQrF44C3WXqaUoH9nnAnTi3KIo9zOeZN+Zovd+fgc
	PckgD86I71HtPV4pJie/k6G7sR6tE8U3L217/R+ETfnryDHk69du8PtRIjEaEue3CtRnJAhBLQg
	5W27Rc7lOOLu9sk614wVUsONlkjVa7zNK/7MtU3Hyj6gYJPiDl/xQ9IVGEA19l5dDdwoH8t3CjY
	JSdJ4mqvjmADL19OwYi74RbGsObI4XJdg9XJPG7QIxJzOq23ETPvO9VsSxAkSjKrF0+gzCa5zJz
	fiQ9XJAYI9O2DR0kGY8CXSV6HLK3EJovvuV6F82bXV7CoiLWIvy7IIVzn/iLgOaoeQa/tbAzyGT
	8PD41lAw1pzrv9p9czcVvySqfNMr9G7MRgcu/wRiT5r8d/vIkDwj2LpgATpSp1n9/4fBCVL/zJ7
	i8nuUykb61e5G/U+Tcm0uq4pCnMWPyJFjOX3HdOpo5VLMh9AZX4Pnm8DAY6/KXUyJCFwDCqnSnP
	mJ6/3aqAYLT63nSLmlVFrvoOv4+5qNNFHzIeLi6txq1oR4=
X-Received: by 2002:a05:6102:2d0e:b0:7d2:c903:515d with SMTP id
 ada2fe7eead31-7db48eaebd3mr2171589137.7.1796852993278; Wed, 09 Dec 2026
 13:49:53 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209030310.1207320-1-rjethwani@purestorage.com>
 <20261209030310.1207320-2-rjethwani@purestorage.com> <1796814038.1.18709.0@kernel.org>
In-Reply-To: <1796814038.1.18709.0@kernel.org>
From: Rishikesh Jethwani <rjethwani@everpuredata.com>
Date: Wed, 9 Dec 2026 13:49:42 -0800
X-Gm-Features: Aa3M54pNeLK5f7wsbMebrr5jaZShyFad9VHDehSqyrclwSMr9DObxOKEaRS1hmw
Message-ID: <CAKaoeS1Z0tC8Z7YFC-UrmMdR_taGLLXG-rNAe5ykavFxUmCh4g@mail.gmail.com>
Subject: Re: [PATCH net v4 1/7] tls: device: keep tls_sw_fallback() from
 encrypting its own output
To: Chris Mason <mason@kernel.org>
Cc: netdev@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>, 
	Sabrina Dubroca <sd@queasysnail.net>, John Fastabend <john.fastabend@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Willem de Bruijn <willemb@google.com>, 
	Tariq Toukan <tariqt@nvidia.com>, Shuah Khan <skhan@linuxfoundation.org>, 
	Jonathan Corbet <corbet@lwn.net>, Stanislav Fomichev <sdf@fomichev.me>, Joe Damato <joe@dama.to>, 
	Alice Mikityanska <alice.kernel@fastmail.im>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:31=E2=80=AFAM Chris Mason <mason@kernel.org> wrote=
:
>
> On Tue, Dec 8, 2026, at 10:01 PM, Rishikesh Jethwani wrote:
> > Make tls_sw_fallback() pass unmarked skbs through unchanged, and clear
> > skb->decrypted on its output. Backport commit 7a4b2f431908 ("net: don't
> > fragment decrypted skbs") first: otherwise fragments of offload
> > plaintext can also arrive unmarked.
>
> Hi everyone,
>
> This intersected with some TLS fixes claude was making and it flagged
> the patch.   The bots claim they made a reproducer, but I'm not sure if
> the race they mention below is expected.
>
> [ ... ]
>
> > +     /* Pre-offload data or tls_sw_fallback() output */
> > +     if (!skb_is_decrypted(skb))
> > +             return skb;
>
> It looks like TLS data can also be in an unmarked skb, and this lets it o=
ut in
> the clear.
>
> If one thread enables TLS while another one is still in send(), the data =
from
> that send() goes into a new, unmarked skb.  The next TLS record is then a=
dded
> to the same skb, because tcp_sendmsg_locked() doesn't look at the mark.
>
> The bots tested this with a module that makes veth claim TLS offload.  Wi=
th
> patches 1-3, the TLS data was readable on the wire.  Without them, these
> connections hang instead.
>
> The same race can also trigger the new warning in patch 3.
>
> With the change below on top, the peer gets all the data, and the TLS par=
t is
> encrypted.
>
> diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
> index 80de376a9d2ef..63b91b8403e4f 100644
> --- a/net/ipv4/tcp.c
> +++ b/net/ipv4/tcp.c
> @@ -1253,8 +1253,14 @@ int tcp_sendmsg_locked(struct sock *sk, struct msg=
hdr *msg, size_t size)
>
>                 trace_tcp_sendmsg_locked(sk, msg, skb, size_goal);
>
> +               /* TLS offload data needs an skb of its own. PSP marks it=
s skbs
> +                * without the flag.
> +                */
>                 if (copy <=3D 0 || !tcp_skb_can_collapse_to(skb) ||
> -                   unlikely(skb_frags_readable(skb) !=3D !binding)) {
> +                   unlikely(skb_frags_readable(skb) !=3D !binding) ||
> +                   unlikely(skb_is_decrypted(skb) !=3D
> +                            !!(flags & MSG_SENDPAGE_DECRYPTED) &&
> +                            !psp_sk_assoc(sk))) {
>                         bool first_skb;
>
>  new_segment:
>
> -chris

Hi Chris,

Thanks, the race is real. The application's own racing send() going
out in the clear is defensible, but TLS record data must not.

tcp_write_collapse_fence() only fences the tail at setsockopt() time,
and tcp_skb_can_collapse_to() checks only eor, so the next record lands
in the racing sender's unmarked skb. A TLS-side fence can't fix it: the
TLS push itself can sleep in wait_for_space partway through, so the
check has to be in the tcp_sendmsg_locked() loop, as in your change.

For v5 I'll put your patch first, with Fixes: e8f69799810c ("net/tls:
Add generic NIC offload infrastructure") and Cc stable, and reword
patch 3's commit message, which assumed the fence was enough. May I
post it under your authorship with your Signed-off-by, or would you
prefer Suggested-by?
