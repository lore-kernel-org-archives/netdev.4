Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848682;
	b=O3pR8VLxC4TWTWaInGuXTSWJmRxFePlrwOqyjKS3sNcUX/yMsP9Z7UXnyxHahwJ7uVX6
	 LzYXX4emjl9+PSvxKHLF60vE2Xrb3a8pDkQeEFoYMJiXJ/4WRyXsKQa8CMyLhb8iz2aDI
	 MMBj1FhG8oVppi/qQTO6/ys1PiR2Wg99VJtKM0/+6nqSORh7zzFpHL8YuZBcQ0iYkg0yM
	 aaqt/S+qfYtHOElHtd/OEVBMLjGChjCLyL01qi03aEpGnWWjE4VfCXvRlDhvBdHN9bjrZ
	 23/OT8AuW8UJyQ6ZbqpZOqbxF4UFf8AiO0V/m1DwFkQ1GLIo+BqgUUwmxqgIN8CZLEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=rgfSFDFNgOX/azkXy/NmCSpiJmM5kHW1zaee3u/c6/E=;
	b=KLA7UnCgmt+UOfNcDoi2mY8Lm3JdNj0EYGx1dDd4Ojn1hbpq+kXohi154VLcFGdKXsVG
	 r4gsmf2eCClq3LVs7E2P2uGDWE4Cj82B1Y22eW1TMr/sohqXVdyxpnJSAKuXmvgkQGWmQ
	 T5ggUZ7YzTHt8PJSl6Xepy/pJEnGBH1dbWPPHhgS3OQ84+XIF91GeTrNOfTB2LbnvAYn2
	 E0mWjj7OL1bdxegREeJXGm277GoQLzpxu9SCR6AuOgdaD+EsRwKk8ZSgPe/XpVyvT64rv
	 hU9T3Mc5MTsfrQgA4NGfRagTLDUVMapIGEWmXrm9pmGiAwL4AQ/hAvbiJ1m9RFkQDYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RCXhaFZ2;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F14606A688
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 20:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F14606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RCXhaFZ2
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1b81f073so28345e9.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 12:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796848680; x=1797453480; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rgfSFDFNgOX/azkXy/NmCSpiJmM5kHW1zaee3u/c6/E=;
        b=RCXhaFZ2I7jCsJgzZIT/7p2Ph24n63MnMpJPbD5xGOXu5+hQVVyaXUlzxoWovDwhSV
         IaIsYP55wsifUyF4KYki+i8rDmfxRUElQCn/940m9Skph/SS//VeVS/qWr87d8eB+oGh
         TKEB2XBVx6zQxk7fYjq4vulWbXvpUBBEyZl1UJSoe5PlALcH1Up3pooF+sLQuba3OcgH
         qMeCJtyr+3FyM8WQUK6hSpo0I8UHOzttbOxYBzBXdO6gG8nN3s6y6qgJ+wvQilGC4ynp
         pk/QRtCG4LDt5Lev4IHc/TMfeUtkoNScUCO7Fss+89+YvxHKuPneTIoMth4JbY5plpSb
         rpsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848680; x=1797453480;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgfSFDFNgOX/azkXy/NmCSpiJmM5kHW1zaee3u/c6/E=;
        b=U+Dk5/qODau552ZpaItbWjnL7Hx9YQfCQxwQgL4B/rNOupFJMrBRbcQETN3QQj4PqB
         qUwK9WxUT+V+Qy9AqxRYtPXi8H722J8riWzS3FzY9uLvabTcNPHrMRbfCWk2wJIg9Q0D
         QlAb7iPF3yS4eEGgxpaq72R+GcvIk1Mr016+tsp7U0Jt4KXLKVuOvpwD6FTJhcumpCw8
         72NxnMhhEjDSMlX5fMR7PrEA26pRgqmdBgcLo0J1KMO3TyQggab+4Hhi+0JEqa2Qbfbs
         8iIgZ3lM+Lg5LwVy8enybR7Mbbx4wys0SExUrRUZoDN1xsiEVmfV1gy95TFqS2L2DO7D
         75lw==
X-Gm-Message-State: APuU4Z+6q6vsrpjnwBirdBdI5vKB1IFXvJFAxopffKssbRfWOQfsNl99
	po75oOjh3cplAKBUkk3LJrmNEWglD+RqRy4gtUni/fO69C+WdzfVQNwNcJMocKRT
X-Gm-Gg: AZFdTZfzakLWN+Cg7BW9P8oYKN+LqUi4/k2Zgy+kD9ncNX+V85aG/mtqs/zH0pQtxKN
	QWP9QKNnFrUWid+TXeDvOXsUjJ9coJLMzNaE4PvIeONpEaTEvvVYSavcws1Lc8YXBFqq+O1N5ed
	6R3WnSNfAQCEkpScLdTrE/+4KVmK9UMO8PkwWdG1KDeY83Qgxxck4oVI/XkdS7Hy1LjAvQIcTPp
	c9h03SDr3xyZR0zfz4ogvJdvl3JklFuKCSKj7lDdr6jJIF0JMnGhdgLUYiaReSbYdD2HSSYl7iP
	Obw21Omw2+3FE1xZDNpcqPK1JQLpCNrQ+qKBWgFawAxqzUIgHj+G+J6MrySZ5oB6MpUgSk2nFhB
	/ZXICrS+lZHuPvLJzB/RRk4xx6O+TQfMUXkjs2vFmh0FaPakH3MXyvNopfnj1yLFvVVjgCXFm5Y
	JodOfuTLRMSnjqvkkZ6yvtgNOTwx/uq+SAFdvCok/ewFU/ShL/NwKgAkOHuiD3rbUAmG2n58MgS
	8nhLXrkpzePYKts0Q9REZ8JpQrC96IROrYFPRnciJHFDIrhi5MIIiHMTbILngr2al18R3R6bmmC
	0kBDi4IovxJp6ALozfHzK7C1l2tBEVer/D5BXnGsRhOxW+fqaOA6gIJaqK0PXGDVD2G8i80mzNR
	wtpD3Ru+mmnrwxjpHvnBqGGJe
X-Received: by 2002:a05:600c:6a9a:b0:4bb:7ad9:301f with SMTP id 5b1f17b1804b1-4bc0ef1e240mr49999625e9.2.1796848679701;
        Wed, 09 Dec 2026 12:37:59 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:68f2:6f42:948e:cabc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9bccsm1943875e9.4.2026.12.09.12.37.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 12:37:59 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Simon Horman <horms@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Kyle Pepper <cochcoder@proton.me>,
	Jakub Kicinski <kuba@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] nfc: nfcmrvl: free skb of deferred TX URBs
Date: Wed,  9 Dec 2026 23:37:56 +0300
Message-ID: <20261209203757.29128-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207082901.75050-1-ahmetbilalyazicioglu@gmail.com>
References: <20261207082901.75050-1-ahmetbilalyazicioglu@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 07, 2026 at 11:29:01AM +0300, Bilal Yazıcıoğlu wrote:
> nfcmrvl: free skb of deferred TX URBs

The Sashiko review [1] reports three issues. All three are pre-existing
and not changed by this patch:

- nfcmrvl_usb_nci_send() leaks the skb, and leaves tx_in_flight raised,
  when usb_submit_urb() fails.
- nfcmrvl_resume() and nfcmrvl_bulk_complete() test NFCMRVL_NCI_RUNNING,
  a priv->flags bit, against drv_data->flags.
- A TX URB can be anchored on drv_data->deferred after resume has
  already replayed the anchor.

The first two match the code. I will look at all three in separate
patches, so this fix stays small.

[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207082901.75050-1-ahmetbilalyazicioglu%40gmail.com

Thanks,
Bilal
