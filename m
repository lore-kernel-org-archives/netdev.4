Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798716113;
	b=xrxwacmcMV5jvMAb83Jl4NBEEFIozYf8/dVGghfN9tLnNk6g+Bu++JAFWfIXgOKlKl5b
	 M55aju9KDWvzkvhRJQ3aAcwrW2TclMJX5wbPwRjHnFamv4djTJDaiEON3R48/J4eL0kHK
	 3q8g19SXbTvu/nrdg/oJIty7sJBXAgH7nM8lYCicJzIrLLXFuHWZfB9zp3RlrNfQZaA+i
	 zNkX57RA63JYtBXyq/4GlKCXJgLdKj4TBZVKbww6AOiAqa0mZEwQLyORGnfTbWjzzhyUM
	 wP3VcYHTIzAohZtKoAZa4PzF6CPxhPEbbzxuVWHbd5iHYU3P6API9gjeEdZTI9so9FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798716113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=T5+DYX4UpAkaBF9FdwshqAsDOynfIDF8DvCMyEB+hKw=;
	b=D65A8T1c7vx1pisDeLrErG9rd64R74SuaIrDMF/fGAkAa0fdOcNxEmb93nS5TzvKrIrk
	 UC4W9P3enmruf6OWMAL0APZ/OQjV5gecWpiY27TN/xHvdlLgxnfncDXq23xwynlutVrGP
	 4m33/LI7IlpqWvP+SGgqjkureRFIetZmNcXmJ48BJub0zpssy4/mKFK0HJn62ZpE5935s
	 TSotlexQax61UserYD/gJ6v6KyHizsAj5XXKktF9+lDJvUFHT7UV8HpYcarjO5o6SZKvj
	 E4pGaKjUpO9y0IFb6dzDx7mfhK3mSFzIkpNMeyGzzr4vXM2AabWDZBXYz9lhM93WwIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPI5yGXi;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C3EB606A684
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 11:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C3EB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPI5yGXi
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so2315003f8f.3
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 03:21:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798716111; x=1799320911; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T5+DYX4UpAkaBF9FdwshqAsDOynfIDF8DvCMyEB+hKw=;
        b=lPI5yGXihlnRhii0LRqmIw5uj3zOnhiUTBmP7GMUt5u5sFsAYYViFO7X4ilZRMIqkH
         oqZEMz2qQJiwSZLrhcB9TPHuX3wqUHLAIdKPH9USGbwLGasy787GPz5xbdO7dvz4GNF3
         Ks/Tzsbav5bL9F9oL2g9gFJ+C5hRXAg3PkMArknbCmS3bDptqB21LBGMX5r2MywnOJWB
         qmDLNYTd8vZ5cEZxSOidFeh2z2rB29rlNZdoKjrkxaezhq1yRsxh+RA4xbOHUor5k8oi
         rdVe5ywnFuJnC8ox0Hs4xxv3rncYNbLI0CcjLPONaRLynKVwSLAcfAeMfWTRGOC3LyuL
         xXag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798716111; x=1799320911;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T5+DYX4UpAkaBF9FdwshqAsDOynfIDF8DvCMyEB+hKw=;
        b=MeY5gB0mwHWISS91KvOUqvWOIoA/HaPhBLgA6Llhf1QSKlSUnAa6WLohWPh4l+hBxX
         WxCRTuCmqlgc/5ySvST3AYv6ogERzs59ns/7DUEHdbFE1Q8QsyV1MMxkGaPtNowQWOGM
         lDiXuntEbOLg5v71s2Ei0k+19qkqGERLNTW5qJ1FJwsUi3OS93eQ6ys3uRe0/WHxp1ZF
         Xs/EXN8+i/WeSsPePU/7SoZ9i0su4APgV70487wTZQ3y46Y39cDvwonPuP+3njCpq1Pi
         zquEvdT8x9Hh1TLUfhi5SOx4xb/ueh0z549Ehpn/SvPbaxutsRtY2/vnbzqL4Y5OYT/r
         NH6A==
X-Forwarded-Encrypted: i=1; AL+hErFLThwL7zeBwjlC5neouaVS+48vy792PRJmaQZ/FcJt5C92jG6JrGufXG2BneQfsFPrqsr+82c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJRdyzxIJdCG0LmJP/57M8gsnNM3rpLN4vtp9mXNNzkxgVvRJ1
	4e9Ls69Znoz4VQW8XtxczSJdiUePawYma2C7OlafLfMiH5GJhcqAlgl6
X-Gm-Gg: AZFdTZcTyOP+aVl301FMfGF3lC0BEBvVr8dWQWn1gVJ7qISnEKLNEroqBK/YUsbhcut
	wRkbOel23JIb7sKUOxwRRQjQ0VhZtcmfrVwbMIrNLIlwM3bmZVGbNN+FpR/kf4J5PVWy6+eemD5
	b4O6b1jyePZ+odu91Ofeu75cl3VHr3Sww5zWcMWNExEk5xr332H6Z9GMQ3ci0NuLruI/mhDc7lC
	FavXDSJqyUQwL+XtNxsZzrlPpVu1GJ+8HDRohdmPAGPesDZp4jA+QEk+x6JDVNP5V4fkKzemEmI
	6BshUfON1RMyT9/ryFupv+STOCbWKdYU7SxUiOu41FO1NAawFr2w2jBpm9gm2sM9/yK2c2aG5pv
	xo3UfIytYkPQ4LSBRnWWJU+/uexP8ssMqXIGE1Mt3FMo7370gCMXHo3I2wEXhOSPc85JcunZi9j
	ulMcQ3c4FGVbz8Pk8tiBpiMSqSC29R/m0dDBUWaugUUx1WHMXTJ1sAW2phuLLpNo5jw1npVIFme
	2mdgI8WaTM1ZHW4fsUbGGeCjh03TtmxVLhkvQao1I6o35q5UqNxHDnD4FqMYP2DXaZ3HN+2nxwk
	WuYGmmAqQ/nYqbnX/BOj+L8UN5p7I5BdVVeeYZ1v4za767JPSkQPTOztLMUy
X-Received: by 2002:a05:600c:4ed3:b0:4bd:b775:74eb with SMTP id 5b1f17b1804b1-4bdcf8b89fdmr477436715e9.29.1798716111228;
        Thu, 31 Dec 2026 03:21:51 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm612500255e9.3.2026.12.31.03.21.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:21:50 -0800 (PST)
Message-ID: <cd487c8e-79a8-4bb1-97e2-268e5088859a@gmail.com>
Date: Thu, 31 Dec 2026 14:21:49 +0300
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] vhost_net: do not busy poll a virtqueue without a
 backend
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org
References: <20261231093431.296805-1-omermetekaya0@gmail.com>
 <OS3PR01MB10251BE22A23870BF6C6A8092E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <OS3PR01MB10251BE22A23870BF6C6A8092E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/31/26 14:13, Jiaming Fan wrote:
>> vhost_net_busy_poll() disables and enables notifications on the paired
>> virtqueue without checking that its ring can be used. When polling from
>> the RX path it also reads the avail ring of the TX virtqueue.
>>
>> The ring addresses are only validated when a backend is set, so vhost can
>> access a ring that is not in use or was never validated. A backend alone
>> is not enough either: VHOST_SET_FEATURES can clear the ring addresses when
>> VIRTIO_F_ACCESS_PLATFORM changes, and with an IOTLB the metadata has to be
>> prefetched first, as handle_rx() and handle_tx() do for their own ring.
>>
>> Leave the paired virtqueue alone in these cases and keep polling the
>> active one.
>>
>> Found by Sashiko. Tested in QEMU, 30 runs each:
>>
>> - backend on one queue only, both directions: used->flags of the idle ring
>>   is overwritten in all runs without this patch and in none with it
>> - both backends set, ring addresses of the RX queue cleared by enabling
>>   VIRTIO_F_ACCESS_PLATFORM: GIOVA 0 is overwritten in all runs without
>>   this patch and in none with it
>>
>> Busy polling of the active queue still works in all cases.
>>
>> Fixes: 030881372460 ("vhost_net: basic polling support")
> I replied to v2 by mistake, the Cc: stable comment applies to v3 too:
> https://lore.kernel.org/all/OS3PR01MB1025169B28D8DE0157E19E476E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com/
You are right, but they still do backport when I dont Cc: stable, and
when I did put that for once they told me its overkill, I am not exactly
sure when to put it or not so... Looks like some bots/automation handles
it. But yeah I should still add it when it is an "important" fix so I
can put that and resend after 24h if its not applied yet, thanks for
reminding.

Cheers.

>> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
>> ---
>> Changes in v3:
>> - Also check vq_meta_prefetch() on the paired virtqueue, and do not read
>>   its avail ring in either direction if it is not usable
>>
>>  drivers/vhost/net.c |   18 ++++++++++++++----
>>  1 file changed, 14 insertions(+), 4 deletions(-)
>>
>> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
>> index 2adfe3678f..cc92391525 100644
>> --- a/drivers/vhost/net.c
>> +++ b/drivers/vhost/net.c
>> @@ -558,6 +558,7 @@ static void vhost_net_busy_poll(struct vhost_net *net,
>>  	unsigned long endtime;
>>  	struct socket *sock;
>>  	struct vhost_virtqueue *vq = poll_rx ? tvq : rvq;
>> +	bool ring_ok;
>>  
>>  	/* Try to hold the vq mutex of the paired virtqueue. We can't
>>  	 * use mutex_lock() here since we could not guarantee a
>> @@ -566,7 +567,12 @@ static void vhost_net_busy_poll(struct vhost_net *net,
>>  	if (!mutex_trylock(&vq->mutex))
>>  		return;
>>  
>> -	vhost_disable_notify(&net->dev, vq);
>> +	/* The paired ring may have no backend, or its addresses may have been
>> +	 * invalidated. Only poll the active virtqueue then.
>> +	 */
>> +	ring_ok = vhost_vq_get_backend(vq) && vq_meta_prefetch(vq);
>> +	if (ring_ok)
>> +		vhost_disable_notify(&net->dev, vq);
>>  	sock = vhost_vq_get_backend(rvq);
>>  
>>  	busyloop_timeout = poll_rx ? rvq->busyloop_timeout:
>> @@ -581,9 +587,10 @@ static void vhost_net_busy_poll(struct vhost_net *net,
>>  			break;
>>  		}
>>  
>> -		if ((sock_has_rx_data(sock) &&
>> +		if (((poll_rx || ring_ok) && sock_has_rx_data(sock) &&
>>  		     !vhost_vq_avail_empty(&net->dev, rvq)) ||
>> -		    !vhost_vq_avail_empty(&net->dev, tvq))
>> +		    ((!poll_rx || ring_ok) &&
>> +		     !vhost_vq_avail_empty(&net->dev, tvq)))
>>  			break;
>>  
>>  		cpu_relax();
>> @@ -591,11 +598,14 @@ static void vhost_net_busy_poll(struct vhost_net *net,
>>  
>>  	migrate_enable();
>>  
>> +	if (!ring_ok)
>> +		goto out;
>> +
>>  	if (poll_rx || sock_has_rx_data(sock))
>>  		vhost_net_busy_poll_try_queue(net, vq);
>>  	else if (!poll_rx) /* On tx here, sock has no rx data. */
>>  		vhost_enable_notify(&net->dev, rvq);
>> -
>> +out:
>>  	mutex_unlock(&vq->mutex);
>>  }
>>  
>> -- 
>> 2.43.0
>>

