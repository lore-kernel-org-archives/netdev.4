Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797133553;
	b=WJi+jMgVyr4YF9P8wPNf9CIaVLNN1SOlPvFyN6aSbhzOKBbi8JJHIGg+dhRpGewGm/62
	 do+noCeI1ZPPPzPto14vOoeorFzzJkRKQYTudtH5BM7ECF8ZCmZfGejSpKwxXzg2Gegdo
	 Y/kKqQv8rTVJ5Mhnm7TdU4P68E5HZr+JxPGvb6geEGmOM1/ngEhQHXtnNleUGo+2EZhw3
	 9lCpl6nQFwX59Q6tUhEXdINHZN++MHF/HySHTNr4E0piGALa1DLhUCcLbFhOKv/5dlbsY
	 A/pgBLAWelm0XsNU9otFWFXN+qGvR8PFeyyfk20X7d5sel5XLrlmysWFVQzuUMqeNYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797133553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WBgi5wqIuD7ouqJ3lrvHGjkxW9+jVc45u4B1uUXbOCk=;
	b=NgSrfS2RGr7f4dXTqj6kBjnJ/f+GorZVzxqe1nblLgervLyl0Qoru10pogdX/R0gBM+t
	 anb7doLkUMwhKdIXXsZjH9HMfNrUd8fhimYZk3z8f9hDfyHPYlAa87mqWy5wWDZ/w79z1
	 z+hv7/qAPHC3DwFvu9pnP4EvcBnp/q3CrXyGDDe7Y8SZnoC0O5tD3z3TfErZHG1IftMf9
	 s0JTRRAyGFf9RU/DHcmkzxErBk3bdernl3vBGhNCHwWiHmc3adpPWplc3/pC9mdbo9syi
	 yvnuBmqVgFlQawsa5+9cUKLCFrEGOUY+dhjwqTFbenB2fwvp8HMdgeVg7P8jf9GvOYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0pmhXDOm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0215606A327
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 03:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0215606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0pmhXDOm
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-49429181ce9so1243722fac.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 19:45:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797133551; cv=none;
        d=google.com; s=arc-20260327;
        b=d0kj4kNJ234UsrRxk1rqAWIVkbyz0lPQGwV4fYvsTO7w8Nukb9aMlkhvZN2XjJmrkp
         V/7phzDZ5xMkkUVRP4qBRwc6wD8kGk/GDPgX/nQ8SoNHXbAAPvnXfcVgCCEj1sdDDt1J
         JcjAdKVO/UTxj2+TcuhfbkU+rGwYKXjDZh6lfvr954RkEHahvc6QG3MQ1ivVXFtHeum1
         CFzXf6AS/adWS8dDsTY5Ngym1AVUBuBiXk0rNpQlRrtUfCzFCpxiBs/WpvrFmbK+9kUt
         IL6qlSYeViFwmtkECdYGPOyEKpjT9z8EQS6FSqUkpoesrrWhcuP/TjxjY5ePILRSZNBz
         kl/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WBgi5wqIuD7ouqJ3lrvHGjkxW9+jVc45u4B1uUXbOCk=;
        fh=NSZFVqK2RYsb6XhtgiZZS0WcESoS5u5saoCyh2BwBbk=;
        b=f83ODt39t1wb8re2Wr05OrhTOE9ZmPHc5luFW58hKuMUt1M+EWKTSi8wfy6NWOE30e
         FjLXeg4IvdSq6ATRuyq0RB6pY/BzaNuMJ7xraELzpfaGGDobob+dFx96T/rsVRtMAAw+
         9AGXh0N0J9Cg+FFgjdfaIErCIQzPd/0ZLA6DGimIzRq5wXb3F7h+oivKacn+0aFy1Ar8
         /xHxwwtv9HDWwZ54JjqTxG7mirFwYEtXJfKNcJi+YLOEzsVMRtHl2N7D3pSYAtvbH5Zg
         T7BnwXjAFU5I4kUuXE45oeqZH5R+HYEvu/3D+OLUpdSI/CGr1cvjvyp7QtPCFh6YOLWu
         NG/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797133551; x=1797738351; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WBgi5wqIuD7ouqJ3lrvHGjkxW9+jVc45u4B1uUXbOCk=;
        b=0pmhXDOm6QrSY6r7ESTQ1045j6KLGjnYtgZnJ2qOiGGjEBNdky/zjhyVgDVJdrFOH+
         /Liyo1XG5YwcaOklgtbH5PuKT7yamBKGyuBhDN78jy/yUEJ6qZIGKtmoUGbNnCP//X6z
         KeLs1YJINNC7GAMinWXbSLS6hZA4XKCqRYD/EXlJAr/GXmVcCjOc5FAlDvFctAharBLy
         oAlStlw8wnK8pbNvlXT7PZ5mWKw3jvbwzC1o7FhF+1YntZ7M7PVd5mLWeaK9vZlHxVOt
         FeevYjE5o1RXOsTfjclOH6REY+gN0/HwETFlHC4YS5Pp0TPcxAQG0KZunlN241n4p+hS
         55Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797133551; x=1797738351;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WBgi5wqIuD7ouqJ3lrvHGjkxW9+jVc45u4B1uUXbOCk=;
        b=aESIIV8qvsfHTrnqtOaUiqfUuGnMr0AW7jMh2tuzmtDq46p7mzYoHxQlz4cC9S68LQ
         T9o1HPLZd1XmrVrK7UIg2G1wExWipqu0On0rXg6cit/vXVSVYC5hNEWYgJ5r3Iah7ERI
         foya7j6KoQAgWmHmV8fmJTtoiSkaRso+SSRmUZok3BBNd4f50ezWM6Dgwbzu/W3ueDAs
         rXlT/igoVSuBu8TlZKdd/VHZpqTstW6+m/FMAGrVQHde/90Ax6sIX4eoLCSTcmHF3VgD
         wcDpMfZMdWJjzGlY3X2LdxHGzxLxSJ/tWVHhYYkiUuFEFyai4b/XQLNNRKLlJFLPy3ep
         OwcA==
X-Forwarded-Encrypted: i=1; AL+hErF3r5MzJ/EmCVh14IDWANNFYA7xd+vngBUWLyBoLqi3LpR/lSOLK92Yz2JvVG+pPbjIofPriTo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8AyvOFg+FJKBUYisxNkHntCYM9cmn/XfaoIbR0BJ7LNbZioAdu
	bXwv76SBPQmdnOiwcomV9EKzOiToJJDrqaDdxo9gXYuWTe8gVRMAhLBaf6qswbaQBymvu3MC6kG
	99tmJmVOsTmzt23Sm6ivJqrjlLk6fRjc=
X-Gm-Gg: AZFdTZdime6mZRjAwnic46oCD2tud3FAElqVG4N8XrI3ljWbXVFLPa+/MtVosLDvKBn
	BP1EJzmXaDmeO1KmKEi9Ekjkmaa92lyr+I0QZNnUxAxWnKWiN4OaV6MHEeF9vsUHN/wdLVLl3Y9
	jrUl+dJQWTd7VGgWH/ybjDHz9WwTmzMDKzZjUpY/36MZBKnMANjq5dD6zSvD/FTV9LEMy2M/886
	FCPIPTtRFK+pT776AzqOkhixJ7MdyvpV7B82mHctlN/eNcivXlTL5WMXEhxXQy/vzzrtGtOguci
	9XSeu3C+fiq9cTCmHsInqFtSnGGa+Pu4IF2JjI0VUS0MBI8NgR0FnyqjwsUUJ0as4fn3A1+Fzl5
	MY+aD4gdfKd4kqWB378nr9+fDf9pzGqV/+Y/7JH6SQa5OOULjBae98GuBFlCPXMSGWM+H22i+8X
	rzgiv8Di8opMe6MWofhZJ3V6llpC9s1rFuvqJAUHfCvD2W4mfWl1k=
X-Received: by 2002:a05:6870:612c:b0:4a8:bbb0:bcaf with SMTP id
 586e51a60fabf-4fe2ac1c269mr3124985fac.27.1797133551603; Sat, 12 Dec 2026
 19:45:51 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209062415.1395606-1-bjorn@kernel.org>
In-Reply-To: <20261209062415.1395606-1-bjorn@kernel.org>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Sun, 13 Dec 2026 11:45:15 +0800
X-Gm-Features: Aa3M54pTTdWFoGE_icBvKkm5Fr6hDsJ8iyTV0qwKsVY-esFktDd0ktqji2zkFek
Message-ID: <CAL+tcoCMCBKL-g1iODuNCZGoC9s7FkQvVWpD+Cs57MPfyzW58Q@mail.gmail.com>
Subject: Re: [PATCH net v2] xsk: Annotate the lockless accesses of cached_need_wakeup
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: Magnus Karlsson <magnus.karlsson@intel.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, netdev@vger.kernel.org, bpf@vger.kernel.org, 
	Stanislav Fomichev <sdf@fomichev.me>, Simon Horman <horms@kernel.org>, 
	Jonathan Lemon <jonathan.lemon@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:24=E2=80=AFPM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.=
org> wrote:
>
> Drivers set and clear the need_wakeup flags of a buffer pool from
> their NAPI, while sendmsg, recvmsg and poll read them without a lock.
> Currently, the RX and TX flags share one byte, and all accesses are
> plain. RX and TX may run in different NAPIs, as on igb with separate
> RX and TX vectors. Then the helpers of one direction read the byte
> while the other changes it, and two updates at once could lose one.
>
> KCSAN reports the race with igb in zero-copy mode:
>
>   BUG: KCSAN: data-race in xsk_clear_rx_need_wakeup / xsk_poll
>
>   read-write to 0xffff0000ca569ba5 of 1 bytes by interrupt on cpu 0:
>    xsk_clear_rx_need_wakeup+0x6c/0x90
>    igb_clean_rx_irq_zc+0xac0/0xb28
>    igb_poll+0x7ac/0x20c8
>    __napi_poll+0x64/0x218
>    net_rx_action+0x2c4/0x670
>
>   read to 0xffff0000ca569ba5 of 1 bytes by task 328 on cpu 2:
>    xsk_poll+0x14c/0x2e8
>    sock_poll+0x158/0x180
>    do_sys_poll+0x520/0x8a8
>
>   value changed: 0x03 -> 0x02
>
> Keep each direction in a field of its own, with a single writer, and
> access the fields with READ_ONCE() and WRITE_ONCE(). Poll reads each
> field once. The TX flag still starts set at bind, also in copy mode
> and for drivers that never clear it. The ring flags are still set
> before the cached flags, as before.
>
> Found with KCSAN on igb in QEMU, with a zero-copy socket whose FILL
> ring runs dry. Without this patch, a run gives 103 reports, or 257
> with RX and TX vectors on different CPUs. An AI review of v1 found the
> plain reads it left, which still give 3 reports there. With this patch
> there are none, and the AF_XDP selftests on igb and veth are
> unchanged. Not tested on hardware.
>
> Fixes: 77cd0d7b3f25 ("xsk: add support for need_wakeup flag in AF_XDP rin=
gs")
> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>

Reviewed-by: Jason Xing <kerneljasonxing@gmail.com>

> ---
> Changes in v2:
> - Keep RX and TX in separate fields, so that the helpers of one
>   direction do not read or write the other's, and no update can be
>   lost. Read them with READ_ONCE() in the helpers too (Sashiko).
> - Say how the race was found and how the patch was tested.
> - v1: https://lore.kernel.org/netdev/20261207160128.3797634-1-bjorn@kerne=
l.org/
>
>  include/net/xsk_buff_pool.h |  3 ++-
>  net/xdp/xsk.c               | 27 +++++++++++++++------------
>  net/xdp/xsk_buff_pool.c     |  2 +-
>  3 files changed, 18 insertions(+), 14 deletions(-)
>
> diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
> index 02e89350faf9..cc2bb8aaff45 100644
> --- a/include/net/xsk_buff_pool.h
> +++ b/include/net/xsk_buff_pool.h
> @@ -85,7 +85,8 @@ struct xsk_buff_pool {
>         u32 tx_zc_pending_descs;
>         u32 xdp_zc_max_segs;
>         u8 tx_metadata_len; /* inherited from umem */
> -       u8 cached_need_wakeup;
> +       u8 cached_rx_need_wakeup;
> +       u8 cached_tx_need_wakeup;

From what I can tell, this field will conflict with one of the
patches[1] I posted to the -next branch finally. Probably then we will
do some adjustments around this.

I like this split since it avoids touching/dirtying the same field in
different paths.

[1]: https://lore.kernel.org/all/20261210234743.71506-7-kerneljasonxing@gma=
il.com/

Thanks,
Jason
