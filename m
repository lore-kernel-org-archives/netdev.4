Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798893172;
	b=vPV4OrgytXc6Rtpw5B+pt9rY3IUrezss3m4qeypaqOoBm93P0y5JxlYydrZJfE9wkJUP
	 jYyMjf0rCaOJ6eTEjzRWqxa41eS+yOwNBTnTxRvppIiJqAjgrZinqHyr5RSQ7tYUsytAE
	 uDzFxgHkxg+MZ6O68fYVlyFGeoAGuTETDK3/GF6LMBgKTIbCSGAyhZKoYF2VqPqx+8dcY
	 Dj/zmP9LXm3sofp+ie6hGNdipm+5E0alomQKGnqAJ5w/thNa6tVGOoB49dAyNErQsnNsL
	 /BqgnrmtrVRDXCgTysZvjWCGX2lvglHRcd5B5B7cuJexhnsAkm84qH9yK+pn8zHbLWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798893172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Fz7eTkY/cQfDuQ8TtLggK560ob2DGsYc720APU7hIwE=;
	b=u8WrfcaURra2qzVoVA1GiadYZnHvtjt1go2EcAZgkEyiFvTPXqgZihjSRky//m4tREKM
	 79dgebw5pSoPadLT+O4Muw9LVyKxP66q8Q49UGHvH9HYG1X1Q2iNdYJ2vm2j/Fc+Yn0qk
	 zmzHDaBjfP+YJOEsNjvFwSZOhtFOLA9mg0FFj4OwI/TAgYaTzPWFETgowLg8z1mLhROhe
	 LFxoGPfLUzOKghRlOsinCsmItZklNoSCrTNHQI3KDx77EFINxeB84hXNStkaqa/5FTYov
	 VvFiEULuzr8geWG7L/l0egcSyCv9VkBKMhmJtGyNoE8uhrU7HI5sJ3s1V/5UeaHxo5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TafTdZ2k;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B29606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 12:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76B29606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TafTdZ2k
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so47412305e9.1
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 04:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798893171; x=1799497971; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fz7eTkY/cQfDuQ8TtLggK560ob2DGsYc720APU7hIwE=;
        b=TafTdZ2kQ1q8R8V7cGjbM0btDc335us30TavdQJX3mSbfN66dgr+Dq5HRFlAmHA+H6
         ti5oTkeVWhsJb6mc8JeoZEbnhm9307v/IwxavH/0IIrNhJJR4gGUqxd9oOmXPSlG2lPv
         7Yv6NlZj6qxzVeMH0vZpXMDJfnUuykJr2gAtN4OFECc4mcS3vYlUFZtMADWqKP5Q1zYY
         bsEREVnNqYzx9onaHElrIe+I+RtjC95ZhkvbxlG/jfgWQt1xR913fL8byrguZYCDevj5
         UuREQMoSi3z+fbvRLyCTwcCqH4ak2vd+LyB38oWYEW313TtouPvGdvz2JybgcfBN0DH6
         VtPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798893171; x=1799497971;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fz7eTkY/cQfDuQ8TtLggK560ob2DGsYc720APU7hIwE=;
        b=d9sqx2aXTQnNrLFAQgZI5vBty8s8TSLJLpSVydnK086pc7RH45IiZZq+pLo6OMCmML
         axnUFg+P2TyGTZpX3FL+2WOde/FL62yponY+z9opEGzCxQ3fz0CZdn5CFmODTJkcNE0U
         acZQu00j/221r1gUDTk9MtguX/2QatK5unFRfl0OF87q3Az5r+nMASZu16zUfGu6EiDV
         gIprHWNUilNswpnKOCFORpVQ0X7tseR014IlD3G80ghsyRck/fSWwNKJ6e6yLWRJxT1E
         CLbOvTbSyhn81fKBWcXhRA01wPSwqW+W5aVnTfyR/AeRcowi6N/3rdoZfBRe7IrnBJ9U
         UIAA==
X-Forwarded-Encrypted: i=1; AL+hErEBL+CvSlQDvsVk0fGk+WWP4VV7nmiw+4z7Gclh+o25aXNd6iA4Cd1tlQaGRIEEBHjoa+mDHIk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEq/wUHrQI6w5jSqLjiJCygZreh0G+fOUz/XQhIAhfdSRcXpSBT
	W4gtkfsQ7bbjrZrKoPdxa6f4LzQ8dOwGezNxz+k3jJzd3l6rwZq5n1q4
X-Gm-Gg: AZFdTZdV3j1yNwAaugmpkfbuP3p9yaQvY5COB7geVVZL2wY1/SzQ4+Ulk6JW8y2MH9m
	ylAlh9bx5LpaxySFqxBJ7z5f0JALS2snwf9DnnrWVC4CCn/mLGhXVbR2SfgmW8SPyPkdpZYZ4/s
	IfYTAH7Fz89IEtVwN2MtPcCccEfB5hOAt9dS2cBNn7wikquiF/lEJ0XPm619rLGhPLaHrMwCDb+
	lSWiVH3wrkvJmaYe4SAURU0ak9Bbsgr5v1aKo6e3whEMUzgM6Oz/bworybRWkfyQBlOtkuYIXnd
	gr4XeyzrtvEcxaJ4zcvuX66n9ze6TftpsolUOcMvJgs5znkCBwqhF7cctMOuegFaDtRUPMJJiyH
	w1ICrKQ/ROYjgIlsm6ysFA04UJE7vsjZ/pOVJjWEy7TDJdHujO9C8nYE/HTbKo8eWvmS6b0KIcz
	XOQ9NaXwXRSn5FPfix5xr+Ezx7o66XBwqZfylhRs9FNVs2wPhB2zRMWBy+2bFJeN6zCS+CQUYZ3
	qNjJlIeyX/4duBHQJoF/jX8Q8ApmYcBBq6Xvs5TI2P+W47AhQ7qJ4t/rE/iNrG6UUyYU4j6HFMx
	+nDaKWERgzwiMX4MkITk7zOF7Bp6Se07rYExkhnvpKHz888WlRMxkG+ThlQakseQwoICD9FGaFl
	/12OWCHU4wQ==
X-Received: by 2002:a05:600c:34d3:b0:4bd:96c1:5643 with SMTP id 5b1f17b1804b1-4bdcf8b9583mr515584725e9.29.1798893170605;
        Sat, 02 Jan 2027 04:32:50 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf4456d0c0sm270611175e9.13.2027.01.02.04.32.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:32:50 -0800 (PST)
Date: Sat, 2 Jan 2027 12:32:49 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Jingyi Sun <1045704958@qq.com>
Cc: Jiri Pirko <jiri@resnulli.us>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Jacob Keller
 <jacob.e.keller@intel.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] devlink: region: use min_t(u64, ...) in
 devlink_nl_region_read_fill()
Message-ID: <20270102123249.4a9b2de4@pumpkin>
In-Reply-To: <tencent_FF67428FF0E2686D2D6BA74FEEACBA261508@qq.com>
References: <tencent_FF67428FF0E2686D2D6BA74FEEACBA261508@qq.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat,  2 Jan 2027 18:13:54 +0800
Jingyi Sun <1045704958@qq.com> wrote:

> In devlink_nl_region_read_fill(), start_offset, end_offset, and
> curr_offset are all u64 values matching devlink_region_create()'s u64
> region_size. Commit 28e0c250f17a ("devlink: use min_t to calculate
> data_size") replaced the 64-bit comparison
> 
> 	if (end_offset - curr_offset < DEVLINK_REGION_READ_CHUNK_SIZE)
> 
> with:
> 
> 	min_t(u32, end_offset - curr_offset,
> 	      DEVLINK_REGION_READ_CHUNK_SIZE)
> 
> Because min_t(u32, ...) casts `end_offset - curr_offset` to u32 before
> comparing with DEVLINK_REGION_READ_CHUNK_SIZE (256), the upper 32 bits
> are silently discarded whenever the remaining range is >= 4 GiB. In
> particular, if `end_offset - curr_offset` is an exact multiple of 4 GiB,
> data_size evaluates to 0, leaving `curr_offset += data_size` unchanged
> and trapping the `while (curr_offset < end_offset)` loop forever.
> 
> Use min_t(u64, ...) so the remaining length is compared without 32-bit
> truncation.

I'm pretty sure these values can't exceed 4G.
So I'm guessing this is a bot looking for potential bugs.

But, in any case, just use min().

Pretty much all the min_t() can be changed to min() but it is a lot
of churn and most aren't real problems.

There are some min_t(u8/u16, ...) which are worth double-checking
and some min_t(long, ...) where 64bit values might get truncated
on 32bit systems.
But you need to check the possible domains of the values, not just
the types involved.

David

> 
> Fixes: 28e0c250f17a ("devlink: use min_t to calculate data_size")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>
> ---
>  net/devlink/region.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/net/devlink/region.c b/net/devlink/region.c
> index c22016f23a4a..51ce73120ff1 100644
> --- a/net/devlink/region.c
> +++ b/net/devlink/region.c
> @@ -813,7 +813,7 @@ devlink_nl_region_read_fill(struct sk_buff *skb, devlink_chunk_fill_t *cb,
>  	while (curr_offset < end_offset) {
>  		u32 data_size;
>  
> -		data_size = min_t(u32, end_offset - curr_offset,
> +		data_size = min_t(u64, end_offset - curr_offset,
>  				  DEVLINK_REGION_READ_CHUNK_SIZE);
>  
>  		err = cb(cb_priv, data, data_size, curr_offset, extack);

