Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736750;
	b=b7Dbe4iFF9APx5bPGwLC+hb2OgZtZHGLJLn9mDS+c1AwZVSnAJUssdVegTXdyGk85tvM
	 eGyz8wjfjfzYUq3cKv3AW1T6JN4GKliONRELMdFJcJTRjRBuECAxhZKZ+UvqsYAb5mruV
	 7/tcqZieuAwuxRkfE/zeZx3FWwmj5R5CZamkZw3pKl/sfkzuSbFjSPp5x7ovEhoALbMki
	 TNmUP+1fdnK9zuYd+qoLl8G8XN4aoBHendeAyH5vZjaseifRukHwWlFo7oZSbSX3kIyNz
	 qziX+yd/C8W3zrTTIjTInNB/EasI+Sp/jOn7/sSDUEtWxf9lZHsQzrr6b8Ow43Syw4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0LIa6rDymZj0Foj0GdLMxoia3VV1sjVScKKkV/bgTBk=;
	b=PX0v53cV1WLNRWpFeNwShaC6sW3JlNDlCi9pb10Xa3E277cogxePRwesrXMgNSWteQQ3
	 v5UGs+yW5w9H7EpnPu0atYwRbu4+lfsiqoZVn60nMefIbwOA2anEI+yeoDW54lfxPQHor
	 bZzRbLz5oOfoybcenvKuzzEYYIK6kAo0CpkHM1K1TLcjmhvyVLXy7TD9CjH8BgC5mET0C
	 USqB3hFBNKx8hq5l/ZyyJwxVG/FVAMOnw/DZIta884TFLIsmou5kNnsV4++D2trHJ+iQu
	 Zh7tdlngVRTAyCIFCOyNPYL/kYvhmReXETsI0noLsxh0pLu5tyKI4RPxO7KtPsFbAKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Evy9JbxY;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86ADE606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 17:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86ADE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Evy9JbxY
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so5131490c88.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:05:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798736749; x=1799341549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0LIa6rDymZj0Foj0GdLMxoia3VV1sjVScKKkV/bgTBk=;
        b=Evy9JbxYuw0zlzVbR0DBPEIQjI1Glt9hme859FVbDyiLtqXKdkPHxyDkzgDwiqYZRx
         i9wpHtN+iuPLX6p36xxx6q6d4JZWjS6JPva8eYK1C+Bmw//N7+IIypD/vnq/I/0Xq93L
         Ymux73AaFc3GS8cb1jPgEGGzyBUnRV+IWfcxo7HmHK40TjgE1EDtHU5EpTpJ8SV2Ae1L
         O8ZxlOGKsLyQTviw/AMylZYr1cfhldKBkvAvLksOe0W0ujbnQxYP+Fmq2Z8fdMHaEbI5
         jPf64q7W/e2CZw3cNunvAvG1ZHA8Z3bgvzAEvsOWyxa2HWylZvG174gi9dHzXJv7O48e
         g9Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798736750; x=1799341550;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0LIa6rDymZj0Foj0GdLMxoia3VV1sjVScKKkV/bgTBk=;
        b=YZsY6qNHCOWHL/LXyQ3LkKhNCzDOA7EVkLxn2Pm0khRGbGBXgudINDecYFOkalIUc5
         2s9MvwocHrF3IzR4M75TjiYvOyzImdsWiZVYlR9EQh7N9JLkAF4zSwBHudZeITIqG1cr
         O4Tr1D1b/DrJyZBGfTlVddCL3ZDFPVfT0eiEWK+DGTUzvevC0VxXcfDDKGvadgN5ccOJ
         JqonUJ3NKxroPWRKmT+gdeB2I6UtcBC5SAUWvI7iGlxWtlE7BwsXnKzZpJQm7tZRoUUR
         wvPYbny9q3taRVvo8HSgy3M+7tkC73rHi4HFbxln6NCW0jRRWhGQU/nFas97u2sAz8t6
         KkNg==
X-Gm-Message-State: AB4q+uHvhssFsZBxVgPqVqR5CjPDeYGv6u/vRuMXgiu26MlCeUx01871
	jJEm7fGid/YNDPAplsFJ8FtbbV+gBOreSjVV/EB71rITJvS4ZdjiVbYHXBAhHVjAAN0=
X-Gm-Gg: AZFdTZfCeTtuTdYUeMsyyH5ci3HO19CgQMbSvpbD3+nZxj6aCkCqEnQHZhe6QAcBXJe
	2ylp3ReeAWARQAR3fT3O+25M1RrHj5VvrGvB7WeWXq9Vx6YxVaBon5B1qcb38L6/2FC+trZlmZy
	5oTLb6laITAkBnwN17r6v0UWArsoc9cLlNgjaoWhJ459SpXvQIADUyfCBVlCpERzkzW2fv4ajBL
	NhhKRIYD4g/ifU9jTEWOFdURr8djZXs1xMGyT4DYAzF5Mr/RLr5mMU6K4jT/LrN6k8j+4+MoVOA
	Yzka6eBpeNRA6XQIbs4DlVqoMnaD5+LEqElc/88lVNhh4J5/NIY0IU7fSF8LQpjHuD8M9/hAKPs
	FPkx+8dacVkBOrAh0Jc56qBKc+B4a+/CvHN408q9ssRbJ5toUnJYNr3A/xS8YhGfoA6aMsg0Jus
	WLTzfiE6hy8H8tJ72zqec0tHt34dhtUgMfMopgmWVMC2ZIj3RjFD77dSSZU1JkbgODpnFRffLZi
	SsKj6IuI11Acm7B/4wogPOaZjWPqC8BWzRJDzzponFSGSRV7EVJz42e1fomp2PSb0qy254R5/U2
	iFFJRT6xhGA/0r7Vpg1DFJLqXUlSdj+mKdqH7PUdIjsSNNrEKUxcqBlsiStGXEL11LQFciBfZra
	CLNeuVS7nPoAZ/KNnUeaH+IMG9If4Ijh1+Sh8AM5qIRwL8b1kh0FeYcX4gT/nfSbLxnTiqtHmOd
	0yeQJta4Z0p54SrpQIeB5S0oy42780T7UeGnFl38s=
X-Received: by 2002:a05:701a:cc05:10b0:1bc:def4:fde0 with SMTP id a92af1059eb24-1c9b98bd919mr29692255c88.24.1798736749444;
        Thu, 31 Dec 2026 09:05:49 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm105634290c88.12.2026.12.31.09.05.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 09:05:48 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	vadim.fedorenko@linux.dev,
	andrew+netdev@lunn.ch,
	horms@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	jiri@resnulli.us,
	arkadiusz.kubalewski@intel.com,
	jonathan.lemon@gmail.com,
	milena.olech@intel.com
Subject: [PATCH net v11 0/6] ptp: ocp: fix SMA initialization and route handling
Date: Thu, 31 Dec 2026 09:05:40 -0800
Message-ID: <20261231-timecard-ocp-v11-0-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

In response to Jakub's v10 review, send just six small SMA fixes.
The original 12-patch v10 series is not repeated.

Initialize FB and ADVA connector state before exposing the SMA sysfs
files. Fix the fixed-direction capability bit and two frequency table
values. On ART, commit cached state only after the mux accepts an
explicit selector. Do not program a route when DPLL repeats the
connector's existing direction.

This batch does not change genuine direction-selection policy,
frequency encoding or readback policy, per-pin frequency lists, or
the shared FB IRIG/DCF enable handling. In modeled registers, v10's
clear-both path can stop an IRIG or DCF output on the opposite bank
when an input is disabled. Keep that change out of this series.

The modeled checks were run on the baseline and at each patch
boundary. The candidate passes the original-input-disable controls
for both IRIG and DCF, plus 100 shared-PPS and teardown model runs.
The OCP, DPLL and PTP objects built on x86_64 and i386 with W=1 and
KCFLAGS=-Werror. The OCP and DPLL objects also built with Clang on
x86_64. No physical hardware was tested.

Coding-assistant support was used to group the Sashiko reports, draft
the narrowed patches and changelogs, and develop and run the modeled
tests. The findings were checked against the source and, for fixes
in this batch, against the baseline and patch boundary results.

v10: https://lore.kernel.org/r/20261219143319.46964-1-ahmadexp@gmail.com/
Review: https://lore.kernel.org/r/20261229161946.41d1ac4e@kernel.org/

Ahmad Byagowi (6):
  ptp: ocp: initialize SMA connectors before publishing sysfs
  ptp: ocp: hide direction changes for fixed-direction SMA pins
  ptp: ocp: correct the DCF output frequency
  ptp: ocp: correct the ART 10 MHz input selector frequency
  ptp: ocp: keep ART SMA state unchanged on a rejected route
  ptp: ocp: leave SMA routing unchanged on repeated DPLL direction

 drivers/ptp/ptp_ocp.c | 42 ++++++++++++++++++++++++++++++------------
 1 file changed, 30 insertions(+), 12 deletions(-)

base-commit: 32e1a480465c3651c2afcf064910df15726ba5c6
