Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798057667;
	b=IuwgoHFD9/Tqi/T2M8IcR1DBYK+TunZsngJqToKfQxMga8IIE7WhTIr6n0ik3NLwwYUx
	 Uu/DTfjbBwTm33qQHtbllOqNSEA6Y7tgf1x2LRRfeyGoCmevHR6QVy8sakEjn7M80uqJA
	 I5UbxnLfqrC0HGZQVMQlXCQwR07zSzPiVoJVSK2h3Z6piYZCohPGyUh3YiVlDeTk/Pjcz
	 XJLhGWAK89zjrSkplQAbsjT5HMXwBZiE4NvWti3gaBgVPr1jyQweeR6wzoWSV/U5Zm7k0
	 FfyEtrj+X0G1EWZIhfj22t2AaJ2vZWA6ZGPzW1gKxT4TIx+C2wpYVKCHSj7+Oz7ZZcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nHywSR8K2VGHvPzEGFGRfGSEdhCW9MF78VHO8xR+Zw4=;
	b=HuJ9Z5m3/5Nxkc2OxWkzZjZjNcY/VG85POTp2FBqgCZORpBLvenpYW5VDJaHRqmZNWD+
	 fs7w7TL0LMOmJBY6SqNwZXr5MWLZFaNAO088Fuah8pAyd8Ikha8urZ/RgSD2jGx8MlTK5
	 Pozn38fG9eRVV1F6TQOQ0jPlVhEtL06hqmqJ4cfJvNjxMkbhYzchFWAb1wCBgG2+3nrzi
	 mCuSVlG3E+J6lImPVfLveJiQ4FmHjn+vQFUjW7YKva2voYeYHJN4p1SBDCEtbysQWS5NA
	 n7Dk4KsvW3ckIZSIavL8E0a+1llAHoDmrVhF1ub471dpb35cRka2vNTK/Rd/mfo7vxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2mYBgRj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A343606A334
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 20:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A343606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2mYBgRj
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8f27d31fc4cso1223731b3a.0
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 12:27:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798057666; cv=none;
        d=google.com; s=arc-20260327;
        b=BzmeRphgvpoRid0Cua1kA0IhOA+5i/2Ss3kd+D9yOz/YvPwH9zUnuP8BAI+q99mF3t
         Y2uKMM4fP3L+gL0NVVq2Aubb3qv8nzrCpXaHN48ys8ASb5pw3n2rQ4a+wfdV5YjmuSnX
         ukTClwTqD0I5JEQ/Y4O2khHUOC8lH8PAt3DG/YoglPTQU5lJ7G/EvnSwgT3NbFq6szKc
         +UFW/+3ns0nR96aW0ffi4TSA04gYlOpHpnzeQSdaPqnBf+wR8Wa+lwfNvXnjQvDF+f5f
         ViouTvYDobJ1XVg6oXQQY31F83e5PNQoYcJeJw/vYPUI3SUFTVWhfaZwbZqZgJmCCZwy
         buow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nHywSR8K2VGHvPzEGFGRfGSEdhCW9MF78VHO8xR+Zw4=;
        fh=oSHohTa4/nOeCg9yUGwo5jREbLJU7aHUQf5/Bu0B+qE=;
        b=LxgLlbpYwHf2HnIp+6Fsq+mn4bCAYR7ZkoN9I5OU5oGbkUIkaF/q1DbrfkWzz1igK1
         joeLvlDBdQp8+nWQQ5odlSLCE7qXsZz5S5byk7tG/+N+rbryzZ5uhKmg4WjqmrxKbkXb
         j/M1Ku3J4ks13T2hkuimFhl+bYrkunPLygAXDMANi5IYys1KFWM5eEBkCJKiprQ/rVqp
         VhkOlXfLJAWDW4DncMhvPqlnPFyFNJvFocap5kvn6WiWYWneG+RXbjq0tm9pM8Q1opNO
         dab5eO4kD7s25WApY9/SnCoZeWNkEmcYzUwyvAqa7/D17vdpytW/AFEOEyuzmmsV6mtX
         Ulgg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057666; x=1798662466; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nHywSR8K2VGHvPzEGFGRfGSEdhCW9MF78VHO8xR+Zw4=;
        b=p2mYBgRjuEwgBx4A8+WgmsX6HHTx5PlTPrJss8oh+wsYn27TztzRcB8o47QDioGO/j
         3Ahhxm6258EnwTHpyYtUs2HyOn9eTOHZsAPyeapYHudhmGxVgJZpA9d/R7aN8td7pZ5m
         RXF/LAyAh24JuNq/tYZFOuz/ZT5iAh5skPK78ETBixbqzzBryegA2i63iYjzLhTcbvFC
         lusb/F25FNo6+qlBugAG8OL2DWbBe87/FiJ+gQu3/CGSmUsu55Q64tUsjYN1Wh6tOlfK
         6z6pqoTmc/R1TagYdUD5p5ZHb9XHob9Ife5c/hxP12I5s3d09cVT3+PYkalfTtW8DLzh
         toxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057666; x=1798662466;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nHywSR8K2VGHvPzEGFGRfGSEdhCW9MF78VHO8xR+Zw4=;
        b=M5I4NLMgJDBL272jHjEoTY0CkBIp5ox1IQf1KRHwB72vyTB0LvCjZiiLbticUafsGx
         7SVgiAg510r1cuzJ3U9hjU66YXhLQ8H/SbCSi8TEcpD6oj4/82ifghD8/w3M84SyFfD/
         YxRWiYXjeVfQ2UlebsBrhHvOJZOqoo+hRVVeoJDCNZJAjCbR+I0Skloz2YNVT9/XROfJ
         qZQt3XAp6QRVvdbOA2vU8agIi2nb5q+N3osKQfsQba8n+5xkMDOCyT83WM4IQqIg1UeO
         WwJYeQ1YsaaTr7vh4GClkRQLO4wyfbJFqJF9fxqWP5MFNgkLeEDRVWzR9s6xvcVDrErG
         N4oA==
X-Forwarded-Encrypted: i=1; AL+hErFqXRGz/jP9QSzRJPUNbMaxuqfOD9tR2bh1ux+iiCOD3Cc/RtjbtV/5nF5YxDvaKZM3wyOe+Lk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEW15KY/pMmYDi78HgGWj+Hb7ojnsYLDdLOMXu/LeU/5oZNn1Zd
	widMddzt9TdOTgIaLSd8/wzgJvt4SpsWG9vOMgbzTcGVGQ0BpBP06nUUH9uHe5H7S2q2CIxJHJE
	byJKtW4fwfL8ZQNwMwBKB11VhR8YJUv4=
X-Gm-Gg: AZFdTZdGu2kaCzUHNoIoa3Q6LUs3Un55AHI0e49q2gy+btAUtOzVeOceNqJeKO/6Wgy
	Ker+Vonc7sGzi5nwD9nDuqm/TbMcwsGXiPQulAeznQcXfvhYw4khVnQQD2tQUA3yfQ3tsBjUWt4
	T6uXMOqIOSBYW959HN5Z+/L/RrH1IW31ShazW1PEkko+/b1e/Voj96JSyLQUoRnDoHUUQwIKXIF
	WxrGhEwW6IBvd5pQZtXrMM3pyjFTg1x8UooFWmrEV331wbJfofDuejyRIsQGNaMeaWaYkIx3ewu
	4zvE3DmNX3UsPI2RQNrdvm3fZ3H8ynGIqIbr9LQxvfoJkk6W86tJ1iUQocXj2pl8H8wC9a/v38g
	BW+dhu9/dodpgIIWoa3d+mCRbJiG30uNZoVbb2HXeRDIhDx7oTiZrC5nqCyRCNsMFbbzkWp9J7v
	AVgNrbrRnKZKRyqUOqd0B17l7+DnPN/5XM9O6JRDQNVVcaTGiV4x9l7NvqfrC8g3ClehlO4GPny
	KwHbO0=
X-Received: by 2002:a05:6a00:2e98:b0:8f2:280c:6b6e with SMTP id
 d2e1a72fcca58-8f274e38675mr6130824b3a.57.1798057666377; Wed, 23 Dec 2026
 12:27:46 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044738.3926117-1-l1za0.sec@gmail.com>
In-Reply-To: <20261219044738.3926117-1-l1za0.sec@gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Wed, 23 Dec 2026 15:27:34 -0500
X-Gm-Features: Aa3M54p2Y0bI0Wkz3nn-bR7Byh9yf3LNQlskXsIf03mouN2Uot6UTNNslI97JQ8
Message-ID: <CADvbK_eg5StGe5ryu=42Wx62orfsjvdzySxK-30hpGHjCvFgtg@mail.gmail.com>
Subject: Re: [PATCH] sctp: include the last complete chunk header in OOTB scan
To: l1za0.sec@gmail.com
Cc: marcelo.leitner@gmail.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 11:47=E2=80=AFPM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> The out-of-the-blue chunk scan stops when exactly one chunk header
> remains. A final four-byte COOKIE ACK or SHUTDOWN ACK is consequently
> missed and the packet may receive the wrong response.
>
> Continue when a complete header remains, while still excluding a
> truncated header.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 0ead60804b64 ("sctp: properly validate chunk size in sctp_sf_ootb(=
)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
>  net/sctp/sm_statefuns.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
> index 6a4205d..c319a6e 100644
> --- a/net/sctp/sm_statefuns.c
> +++ b/net/sctp/sm_statefuns.c
> @@ -3799,7 +3799,7 @@ enum sctp_disposition sctp_sf_ootb(struct net *net,
>                 }
>
>                 ch =3D (struct sctp_chunkhdr *)ch_end;
> -       } while (ch_end + sizeof(*ch) < skb_tail_pointer(skb));
> +       } while (ch_end + sizeof(*ch) <=3D skb_tail_pointer(skb));
>
>         if (ootb_shut_ack)
>                 return sctp_sf_shut_8_4_5(net, ep, asoc, type, arg, comma=
nds);
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Acked-by: Xin Long <lucien.xin@gmail.com>
