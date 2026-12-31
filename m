Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798691703;
	b=US5gUbidDjC/fWhyvu5fggqt5Tpf9SuDlQqH0fpph030PJyT3Mnxde32jUUY3b8Qtn20
	 2ppPQhMG3hbMRDvhE2XuSt721xdA49COIyjVkGBGJRjLcdU8UqGyLEHIXfBDnvnpl/FYs
	 2AZT51P4W6tKBzeL2fHLYLspYiBHB+GOxbbBuumTP58aYK37tqq/KyiEi9CMEci6blq2z
	 lg9+7ZUlkZRYJl6X9jlqoJzaS086WTU9TvzBLoq0D/p3pbkJQ5CngQH789B4Q48r8TItw
	 pr8/WQw569b6c7DitG82qphVN9rXe+e/IHDHNf6x6hqDet5q8zC1KlDV0AdLR7t+y4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=BFKoiXOh0GDU9KhAXakJkpkRrUyBDWxRffHgU11Jq+g=;
	b=YELQwgGgiZFvP1DS1ZJnuGpj3PNO4QeOcrrl0irYudNvg1w486hjgilZiYSFgn3LVxoL
	 4OyygV96EFS2/ECgK6dP95ONZKdIQX7tCudpJ2Tj76n6YclNMd/SkboLmc3EUChG8J29Q
	 3/CwcFRplp9QYxjgG2BEcl0k1tgaIDAOoEyinIc1IGZI/VONV8r2VJDKJwEiYkEKrzCqZ
	 kV/zWjUU3UVMBMiFG+k+FgsuID8S36h67mUiQHZ0RROH73bZ96RrcrZLhTc9EmbChb8eb
	 3foAR3sG750QYY3knBap+h0ccuwPOQqmqnQLgSTRa6f3wFPVkKDi2yXPaiIWi2pIjzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWYztIlw;
	arc=fail smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274BB606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 04:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 274BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWYztIlw
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3be89e2dd94so53908051fa.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 20:35:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798691701; cv=none;
        d=google.com; s=arc-20260327;
        b=ImMj/n0UQ3255FJbP1+gtspCDFaNXN5KXsCzX3hrJI+WBNKPuPzFrIuDRLb/MUZaE7
         Zk3cydJyVeqMyGvk86ZvOLiqMGB+US/Z1g5H3YTjLhaGrKiOHeYSh2+vDdYRcyOyxEqU
         jwnObsmjN9w5K0nzQ6/5gpy8jidLlk9Z8dueXVy8hR/HZCqkwchf3gk0mMoDDxBY776l
         zvpYBfUmORJ/MQGSs/4VUNbg2NcScGzuEeyU1Y27/ks40SnkI3mL3kv5R4Uz+2iODesV
         4DdnQ0mFWE8/cQM2wtnUhnzls0ANYzqrgn5IN6P6LYeCw7E4bFYtpyffJXccXktF+wrU
         DZGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=BFKoiXOh0GDU9KhAXakJkpkRrUyBDWxRffHgU11Jq+g=;
        fh=ZHy0nYqNJ9lPS0TioMOItmRWbhEm8eHV+LQhXq1gcFE=;
        b=jm/3WQXq+xf8OA0XG6V+lPL1xn1HVU6t7ftbXOBOgVQ7OcHR/9GtHuh9vFtlwyzbEz
         V8W+p4aJaTjkBo6qY38zmLvTt9FKv6WllYtdvfOL0V25lbEuacFygLa8ItschVC8ZcD7
         KM7B8Pg+VlMqX6OtfNUIuWVQ8+EXzOAeg7Nap69DdEYjolXTzl8kYgfFEU1vJT4HzpBT
         osZZmMMjcV+uYBm27ep951jJh8uNHTMRgtiUH0aQIJZvcljArUPbFam5m0hBawRcEpjD
         hTULJlKshrXTlMyKdaWBbHJOQqwMsTlxNysTDpa9ugfcA4tgZR9593SHQXTWhMM6MWeY
         dmYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798691701; x=1799296501; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BFKoiXOh0GDU9KhAXakJkpkRrUyBDWxRffHgU11Jq+g=;
        b=iWYztIlwxcF6LNq4hw5ta6BM21/86ctZVK5zEmUpmcxn45mr/Ce3tBm3DUYWGCQvVk
         /vrHmTP05gV7F7tir+ZzarmTKRV9K9LKeAkgQR5j0qSFDMFruf8dYlyrau2VD/2TFi9/
         uJvnRgV7biK80db98ek097pokXiXGkrZdncwsIqJjnkl9Mt1VaCiHmEhw8cH68d/GicS
         4h476Wb2Bd7nDoQ72pdDQrBiJvlR+MyPkBxP1lEa5BMmz8Pw0x+k780A9UC8EVZX7kBx
         +vQG6U/3QYVBwQlVETyw0qOe2yyziL51FBWW9Xxb3PBviMzj/3FaN3nqGVCW69FKYVg0
         rDnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798691701; x=1799296501;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BFKoiXOh0GDU9KhAXakJkpkRrUyBDWxRffHgU11Jq+g=;
        b=g7F1/OLcnrf+rJYy/dgPBCLz7rCe+Tzh2Ovp0HEpXu1x0QpdH9igapzAONGv0zDiBA
         nB/y+nEQcn6JA8pKUakiXLmqcXHun2C6bVrxJl0hJCyDcjR2Cgfykl4w8Y4xdCRrwxKo
         lHy/qwCMYlGM/dI0RqOL6ElXZ8lWiOLrzPbuSTl2OyItHaGX3WeybgR9ucGlfewXw7y9
         h0JhiM/X+1bNxRejg4qriRccxOdygcQcwawgAX+ds7RKn0KEKEY1a8axq3fiTvber5/A
         Cpo6uPPFB9g/jip1ik9rvnU7LBlv7HknK49/+7Tx0jnQ08HkJnfRGU7Ry8RrJARv4f/t
         LtZg==
X-Forwarded-Encrypted: i=1; AL+hErH1MBbC7l6HYJVZjbvQIr8Gfigu4c77mH83Dx24a+tDl7cpbmNG0yqeAXa3Bl8rr+n0VDolHDU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbg6Nt06ebH2bQPvqZ0dsnbMb6nVAwkWlW7M9c32qkbFTXnMWX
	8uYZ08NU3eBNB5oII+eBAr3qOiohXv3UUVELwm3g1aRpdotnfSoy5s0GpZ8WJ1bzHoxUdp8SnA5
	GlPhQ6kvlGEG8rsWZy39Htfk8or4CqJU=
X-Gm-Gg: AZFdTZdnFVhJHYMZn8zdXtGxgGfngNCoNGP5tBsrTm4C0yWMND9fcVQGAyk61DvqgNe
	3F/VgJOiu8pdelwwUish0wqWoTETOaYTc9vaBYu8jMv/OWJl/FBuuY4BwL4HVJqFy+8sePMLDko
	wLO54ylxrTXiDqdYLcrlbeqGsRvf6PHFD6PrIRFGh1zjkwbgPC+xrbvUQ6YrDKNkV4FrKL0sTR2
	mj5yppuCLaukOHYYHR1adqOF/0Kk4Jua+zcAIbOrBZEnr0IIPUl4S3Ky4hHlLyxvNr+ogRb6nLi
	8DVUQjwIPNHacIFvEc9A1Ma5slWOGTAibpWyYTKtDanF/egA+JigbLmYTOIsGcWwiWXBuGfFbE5
	iYqqu6xQ/P2gLmaeD4BebyH/6PL6kREfUe+zkO+0KGKYxYx7/SAxt/lN5i6HIPKTjo+QTz0WX4h
	h/lf34awhejYv6RwE34BgJGNer8Fydko0TrFGcl23w0xHcjj/7gg==
X-Received: by 2002:a05:6512:1309:b0:5c5:c4c4:c131 with SMTP id
 2adb3069b0e04-5c5c4c4c37dmr5269669e87.29.1798691700879; Wed, 30 Dec 2026
 20:35:00 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 23:35:00 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 23:33:27 -0500
From: Yaohan Li <shunsheng1218@gmail.com>
In-Reply-To: <97d0ffe6-a9b1-4e1d-9428-2ab5d4aebc4c@suse.com>
References: <20261222084816.1993819-1-shunsheng1218@gmail.com>
 <20261222084816.1993819-3-shunsheng1218@gmail.com> <97d0ffe6-a9b1-4e1d-9428-2ab5d4aebc4c@suse.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 23:35:00 -0500
X-Gm-Features: Aa3M54rs0VVyhPmjg5QLWpX9v8myQD7PxLUAPUOi9jXd3SjNxC5WlLkzPXGysuM
Message-ID: <CAGTEBTYmM_9gkYE=QALkb64eE2boT-Z3W6u+nkhGFSRrbiKvOQ@mail.gmail.com>
Subject: Re: [PATCH net v3 2/3] net: usb: usbnet: preserve EVENT_UNPLUG across usbnet_stop()
To: Oliver Neukum <oneukum@suse.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Simon Schippers <simon.schippers@tu-dortmund.de>, netdev@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 30, 2026 at 11:02:27AM +0100, Oliver Neukum wrote:
> On 22.12.26 09:48, Yaohan Li wrote:
>
> > In addition, usbnet_open() does not reject opens once EVENT_UNPLUG is set,
> > usbnet_start_xmit() does not check usbnet_going_away() under dev->txq.lock
> > before submitting or anchoring a TX URB, intr_complete() does not check
> > usbnet_going_away() before invoking ->status() or resubmitting
> > dev->interrupt, and error-throttling in rx_complete()/tx_complete() (as
> > well as the rx_submit() error-retry branch) can arm dev->delay or queue
> > bh_work while the interface is closing or unplugging.
> Hi,
>
> thank you for checking this.
> usbnet is written under the assumption that unregister_netdev()
> would make further calls to open() impossible.
>
> I am sorry, but is this assumption wrong, or are we talking
> only about drivers like acq111?
> I am afraid that is a basic distinction we have to be clear
> about and also mention in the commit log.
>
> 	Regards
> 		Oliver

Hi Oliver,

Thank you for the review.  That assumption is right for the normal
netdev ndo_open() path: unregister_netdev() unlinks the device under
RTNL, and I have not found a FLAG_AVOID_UNLINK_URBS-specific exception
that would allow ndo_open() after unregister_netdev() returns.

The usbnet_going_away() check I added to usbnet_open() was only looking
at the pre-unregister window between usbnet_mark_going_away() and
unregister_netdev() taking RTNL.  Bundling that check (along with the
extra checks in usbnet_start_xmit(), intr_complete(), rx_submit(), and
rx_complete()/tx_complete()) into v3 2/3 made the patch much broader
than preserving EVENT_UNPLUG across usbnet_stop() and blurred the
distinction you pointed out.

For v4, I plan to strip those bundled checks out of patch 2 so it only
preserves EVENT_UNPLUG in usbnet_stop() via set_mask_bits(&dev->flags,
~BIT(EVENT_UNPLUG), 0), and to state clearly in each commit log whether
a change applies to generic usbnet lifecycle state or specifically to
FLAG_AVOID_UNLINK_URBS drivers (aqc111 and the AX88179A-family driver in
ax88179a_devices.c):

- Generic usbnet state:
  1. usbnet_stop() clearing EVENT_UNPLUG via dev->flags = 0 when called
     from unregister_netdev() on an up interface.
  2. Terminal shutdown of usbnet's own timer and work items
     (dev->delay, dev->kevent, dev->bh_work) in usbnet_disconnect()
     before freeing the netdev (for example using one-way shutdown/
     disable APIs on final disconnect rather than open/stop-time
     cancellation loops, while keeping unregister_netdev(net) as-is).

- FLAG_AVOID_UNLINK_URBS-specific behavior (and its interaction with
  shared queue-draining helpers):
  1. Skipping netdev_reset_queue() in usbnet_stop() and usbnet_open()
     when URBs are intentionally kept alive across normal ifdown (v3
     1/3), avoiding the dql_completed() BUG_ON when those TX URBs later
     complete.
  2. Handling skbs left on dev->done after a normal usbnet_stop()
     cancels dev->bh_work without unlinking URBs, while documenting any
     effect on shared helpers such as usbnet_terminate_urbs() (also
     used by usbnet_suspend()) separately from driver-specific stop
     behavior.

Before I finalize the v4 split and re-run verification, does separating
the generic flag/disconnect teardown changes from the
FLAG_AVOID_UNLINK_URBS queue-accounting and drain changes along these
lines match what you would like to see?

Best regards,
Yaohan Li
