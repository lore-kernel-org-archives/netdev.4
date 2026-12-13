Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797121040;
	b=5e7cnZSWsFDhO30WjGQt3h48uTAqYKKu4LyCJrvT1rJkrmwTkcLkycT4jw1ckBgiRsss
	 H2i+ZIikChYc1qRVYNGzIndslfpGNP7FRcEiN86a0UynJsQsR8ikdL+tyn2Jp2jmXZMkr
	 D0dyZmqgL2K55bU+Dhsy0hSOPGIogWzKbW33iJgrCGsGz0LtTfVFIfZNSgXy0wU9mZCtP
	 dIWE/c3yhOze/xcYLucUwaWntLRgfJ/XBu8Ka551X9inqinMI4tTXUKYlolO1Z/3FXsd8
	 vOjI8UXxSICQZnAz/+Kf9QRlMnk6Tvo02F1K2xvJxQ/8rYCyaWHMeIseTh/psCTO83Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:From:In-Reply-To:References:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=k6ODnt8nsfR5bGlvqFZrB+8sd2QBdi0eXmfXebNd4no=;
	b=1A4MVuJldJAHbLf84yMlRAuXNl5qQla2zDDvYurIIbQ1e5up8Ac8xGSaYDwecyE0a8gJ
	 6XNMjcUD/vYQgh07w+43Zht1Krp+GnfQMPTh0/rgOWRvKx4iHF1DAxuJPu7u2VogVNDwP
	 6KqmTea5fuIHJsPrv46Wy1TOpfqpKqPlyPEldSsiDwlDBnOlrYU+86aVnEFg0bhQQczBl
	 cnlhEyQZb0MN2SZGLTZ+/h+YfeRsWRKdsVOHDLQAyQpag2Fv/UDySEgUuV6CjJQPw1VHL
	 TQxglK4GoqLSPrP/xMXxAXxRcowaCp/E2RnX4ja0rYNjGEIZd2DVL2uU3w5dYEKvrgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LJzKI6MM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D75AF606A338
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 00:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D75AF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LJzKI6MM
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b51871c5c4so13000787b3.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 16:17:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797121039; cv=none;
        d=google.com; s=arc-20260327;
        b=D7QkKXdGORmXVVFlGIMetjrw2jpLuqk4Fv4sjOAzfLErxd13BlFoNBw2DZiOitGdAW
         jEBBNfROktpbKXMLbimQCT6MqEnp4+FcFbSlJfbgTa85E86Yn/ds9Uc5mw+Y7DFgmC3+
         G2OxOhn8M+J9td0SG46Ei0iYJIzGTpf4uHdv5DED49lYZtUzMW+n77YFCibJ38UheEnM
         gREbjU9TWTqHTHzQuMIK5u4IhPXFJfWH+SzfMKA1P3/sixfiPJKEyrKmFvA4JKTRm71b
         XSJ032gs3aMDBb315ITNv8Nt2BSejN5vqIzeWEf+Wqn/B/1yNuDrp2deRbo2CkP8aFPz
         ITKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=k6ODnt8nsfR5bGlvqFZrB+8sd2QBdi0eXmfXebNd4no=;
        fh=MdFYD5YuG1iaRgxvL37aWntcQDxBJ7QWngs0hTTG3uc=;
        b=GSi2NZ5oGa4j6ZGVs9y9vVBC1ITwwvq1wNit6nWsshTw3QTQ7c9N5jkGPwx7tOlqae
         LZMJ5lFqQM/ZzZaVQo0v86AnGPHbhUvM9jMdVkLBgC2pGXE4cZOqNZrqGexH7jSuZLxT
         8dk9vhw75LV511vzoVo/Du2F1Q+5ziy/rVBTtVLtmFIhtS7i2KVybf1Hvous+Dk6VGcS
         tRMzg5m0/LYPJn7NnMmjKK0aODptuUMhQRYWEae+kGWp0njWmE5UNEb6MVA3v2W4PLfc
         hV4JMdSBTLqo/NdJx0cZH79nkHtDEXixGhSNbIddTHfl649w958CK1oYSLv9t2v4DWRD
         uUDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797121039; x=1797725839; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k6ODnt8nsfR5bGlvqFZrB+8sd2QBdi0eXmfXebNd4no=;
        b=LJzKI6MMGdAdXjmk+7kMG5ySr70OuvkMvHPtd246r8uHmNjLFjL8NksbqsxudvavoZ
         caq8WXB2h2qUEcqijFl0KrY45tv17O5RCZcujIEL0jTz7GkaBBv+2gTgtHeOqs9gExo0
         kafZ4Y+iRPKjmOPkHfcFvwr6qbP7fztUx4N+3TwJt7J4DPblX6gtceBMnKrO4DMwp44A
         fqFC+hlmxhHXFFOSgIsd0IZNrTrAq3P/yLOQ+TRft6rhVCitKEyVPM5gR6imVBVNhLu0
         +L0LZGfol4bCRfHbv6P6mS58otl/bGdGXIQC/fBccw8XuVvwrIaw2P/s5t95GQzo8QnK
         e3Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797121039; x=1797725839;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k6ODnt8nsfR5bGlvqFZrB+8sd2QBdi0eXmfXebNd4no=;
        b=DjSZWpTPj+DxKLgjF1CWD+F2Oz/AYKPr46+cBzX8prGtXTYTIRvRXz9g+Ws7bw6ymr
         cpoK2tx0SNj7OxXVSchl6y2uHfyBpdoTsh4OmesiNpYVGsFbJ9bYRJW6zfaTmUiAXqT6
         G1hJQOftc973VPrDZTmcgDbwG476F3BLD4ibV04nyHM3arvI5wzA6GQYkNgjHvt9x861
         Mfvc2m++t58puI0GdxeQDahtb/StFaWXuhQ+PnHo2OM0P1O4J2jBYFnSO0PNFRJg7osu
         whyfXe53vkwjiECsMEwBNcSuyq2XtQa5lUl2gRKbFcX+yB+2O1PmRQRdztbOpQBYNpWo
         h21w==
X-Gm-Message-State: AB4q+uEKOsgQkpZSAFpocXYSYZVbdDGES6KNYWk5ZQHM2t9b+U9JD5DV
	IgfBLA9BADibEmFV7u+iW1uNlcDpBxWxNtUjTa+9KbM1u3hFrIraHRbVEsHr2LW6DCYCb6DCAGc
	ak025wEgqQcM97iEundye+zU1G62IbPU=
X-Gm-Gg: AZFdTZcRfU5EKXQlrSYOmy8x0pT8L8dpfRJmuAa9xzDYXY2B56m+iIlUABwAS2ldMwj
	KA7SCuvbHs/xl8LC24lkLubxm4wfkpoS/Czfm4g44zK4FWJryimapKm817uz3fz3ifOyjzODpyI
	VZ/GEC6tvQZVWKd/hU5VvYWyrAdAKY6kchEwCMrujvwR0IHv8KM+HQl4CjrBJgcLkGe1pklABNl
	+22jEc7+grWUIYY0+w8MoHLTORjLAmhN+EpXce/7JkezvA9AICSc8sIumKlTm4W6emq8Daxjlb9
	9BPY2w8HYGbq7l9Evv4GHaL9YtT2lCGDrWxwU6ZQejKjomueoknGpeZt3Xyc3nqj22hIAATJhWw
	T3rjlkICJ36G0BUNaLnsARH5T4e4sTIB0zOBZFDh8y3qX6Bc9auZg7h9z9pMkDAfOQFeBPm/YTR
	budYpzAeREgopyvreFjk/f0lDa1zmdrYL1jmAMKJyiTacZumggLonaFTRo19BS9zwCoiO395Az2
	nry61tXHr4ZCnF6Z3L14vFI9NM0a5ampPBMy9/HJQ==
X-Received: by 2002:a05:690e:11ce:b0:67c:2ae8:dc65 with SMTP id
 956f58d0204a3-6805eebb8c3mr1271167d50.46.1797121038930; Sat, 12 Dec 2026
 16:17:18 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 19:17:18 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 19:16:35 -0500
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Sat, 12 Dec 2026 19:16:34 -0500
From: dormancygrace@gmail.com
In-Reply-To: <sashiko-outbox-266089@kernel.org>
References: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
 <20261211-mt7620-ethernet-rfc-20261208-v4-5-9c7c415f278f@gmail.com> <sashiko-outbox-266089@kernel.org>
Date: Sat, 12 Dec 2026 19:17:18 -0500
X-Gm-Features: Aa3M54rxrQB8XLBGX7R_T72zg9oixsU2Jqx1Ul3foamlvUL0T6KEcn2pVbGpFXo
Message-ID: <CAKb52UQkhXkkJKgKCp01Bj7r8D003X9XQFN1fta7wg5_YAEdFA@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 5/5] net: ethernet: mtk_eth_soc: report
 MT7620 CPU GDM1 statistics
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> Should rx_checksum_errors be exposed through netdev_stat_ops instead of
> adding a new ethtool -S counter for MT7620?

Yes. GDM1 counts packets with a bad IP, TCP or UDP checksum and has
no per-queue breakdown. In v5 I report rx-csum-bad in get_base_stats
and omit the private statistics callbacks for this MAC.

On MT7620A, three bad IPv4 UDP datagrams increased rx-csum-bad by
three with RX checksumming disabled and by another three with it
enabled. In each mode the UDP socket received all three valid packets
and none of the bad ones. Repeated ethtool -S queries still returned
the switch CPU port statistics on the DSA conduit.

Thanks,
Gleb
