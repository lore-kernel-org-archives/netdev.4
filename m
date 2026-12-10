Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922482;
	b=5kz0bFlzagDokLni27Yw2px33ZpZFB17uj3SqGWVM/OXDwNWEFrriTdXhUCL8cQbCS8K
	 2niKBaO7AuOqZHHx3rgrU9a9gffUrnFDXXfDvwSb+k7Ueb/hTh9yzDiOwUSrtIvUyWelX
	 EE210r53kd5UxV1orCDUNLgw1gfohdRQ8nD346XQmYsxTNXUDyh+j1wcjNycDMlzYu6RR
	 5zbwKoYZoNmjJOgQcmCBcCuKloHfHJBWVXNq/lKxPJnxIGRjPsg0fW1oTKw5W8i4gR/YI
	 dkJg+iMjpVwRyducH96O1ZR8cz06cfXFg+rzT7Wo9OXFTP1merwWxanQVJA67BiiQjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cjP1tCpxzYlgCr14+WtdeOwaWyJ2nifdsm52koF/zJI=;
	b=Eadfa7GTZnldt+A2y38PC6oeZC59tWLaGMAi/jHCxGV5Qdel5jvQgmCdmSbYhhvWSIjg
	 aEHObSv1tOK23DgLoiq3X7jZ80xWr7TfPORzHzhF2VRVAaW67BnKF47XkvdHVCkVpIB4W
	 axDwP+D0m9xVDun13shPDzDRJHR0W7omuFR/hTEswkQI/mOSRBKf11uYfCGYrWS8LQr3D
	 yPjzPtSaZx+tPqws9CWNoapLc/mGdXsC3hr1koLZOomlPyIDCZ1MEk0HNghCWKlbci5W5
	 tFq/PBeR6YofJnsDy5EJqsosnzQO+n1LtrX43um7sRczEOY7SyMB/q3a4MZLcpapmOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R/TMhmfD";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C00606A32F
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45C00606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R/TMhmfD
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386ab9ab619so3983805eec.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922481; x=1797527281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cjP1tCpxzYlgCr14+WtdeOwaWyJ2nifdsm52koF/zJI=;
        b=R/TMhmfDd124QUbRw6peijsruW+Opi4vVw0E572TRvkVsebZh+jY23FDxQjpRv3Q4t
         PibbFIPzSHS4MnrQWAbpXfVuVDWdzvKlrX8Iut94hjRTRfrL9SIyYkHs7wu0z5DHCT5E
         esQrAgO14SqLW/vqYIFiu9jCj2yZ0wjUiqIZ7cdpD3l4SPUgk1M/XqEyzYsGEkfmEOiz
         h1Kjfvli6dThVdLIwv58KvRmuhNeRYvA6zXzP5yay1qEqVyAAnoGChRz+yFLOPR2+1qz
         zlYRUIMzsOiyrsiSwEYIMLt+IYakmXDye3oGT9o1nNF5MfCBnr5eqZCHPThWJx9e3s4B
         amlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922481; x=1797527281;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cjP1tCpxzYlgCr14+WtdeOwaWyJ2nifdsm52koF/zJI=;
        b=M0NRRz1zazInngC4ULombP9dUw1Qq3ZzBqCd6RdONn3IiB0LIaZtKzheh9CiVVLTSZ
         ST1UgRAzpbXUqLDR6ccD+9iUJiawIRW0fFBlFvTEW0rbQSVSLvvfnQXewW4fz95Fw7d2
         BdgILez+xkpqwgojp7qdTGInxWiFJRfBFcgP7uc5IzssCOHtXuKp0ZNAQdjaezVgZUp3
         CL/eZvwnRQCNNVstZp3kDv+dZWSjxYjj552VAOYxWTFiUSjs3vwg1MxBSjZ0OWilYSAL
         bawdU0Lkdq3rxegx++LVJaIx36SgzuWhgyAsPMlkQlaE4JGjJPIRjO5LjEYMuzXHS2Sc
         Sy9w==
X-Gm-Message-State: AB4q+uHLcB07aEQXXwxA5WvRoWMPIjGNu8tUWrAjyte93XqFPrnTkWbR
	UThy3KwrAeqvC2hHKh/QiQi1qXMM0az/4krW92t/AxsTtD8Ecbx8YNUXkedWNzcWI+M=
X-Gm-Gg: AZFdTZe2E+Bpq6HeCeeoWmMnEbkSmLnUNsaagQx9BfaOoyYbaMJAm82rNLCspNGHazF
	MSIf7ExyD3fDwxz0Q3Bta2tVWkcxi4/8zUTbRwNPEDob/2LPboEUvYHd9/gSBzAjnA7GWBfujlQ
	IdB4S0XP+MX5IYLUIO5VBJmYE8IWkdF6rfasUQHFed8fRmQpQ4mL1uuWZHXxfhmVNhzg7QIxlq6
	qPDeEOeCWIxjMd7jjkBOuty4cVSo0gRojsn0thg3x4mGvLIehObBeb/9GkzPWGfrgU694U6U0WL
	x4R3oeOQJ19Xo0y8RgVMfqeqsV1dnz5dyCEgA2XGq4xmX2rA3ajvaV2lVaA59Dp0MSK00jXOtOx
	ZJaju2t28zjF1FYSKv5ZxgFAm6WTPVQYmE39UO9XzSpDdhYqIlsWdc2hZm30cN+D11Esf9ju1Bt
	OxJ2CkZC2/BLB6PVZZ6Vz3E8vWVI2BVrL1wj6J/jVg1NfM5dBcFGrCAhbVZd9DDalL/trhisJ9R
	JqUPvNJFxuqRdUGC3q3ocEA5LOY38KBNGNz+oPS+dCeOgZjZIQ/0Gaba3gJwFe0H+BbfxvJazuS
	gkF5gjsZnqmogXRF046A0cxNO617v9PHoXvfMMxV6U2CtEUhLHlcSzTKeAtZT/1oK9qpQU63vnp
	vC0gVWQTqpRjrQIGIcwMYhDSq3q98GOBW1A1pctVYwHfHh3//GJsCtLZCBXPlOlGpUpNkUgANrH
	G6dBNu4bkqBW7qB2vIRh9QWX1OThff/0mR1pOTRZ8=
X-Received: by 2002:a05:7300:e9da:20b0:384:d59d:199c with SMTP id 5a478bee46e88-389bc2260d4mr7004812eec.1.1796922481139;
        Thu, 10 Dec 2026 09:08:01 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm19996419eec.25.2026.12.10.09.07.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 09:08:00 -0800 (PST)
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
	jiri@resnulli.us,
	arkadiusz.kubalewski@intel.com,
	jonathan.lemon@gmail.com,
	milena.olech@intel.com
Subject: [PATCH net v9 0/8] ptp: ocp: fix SMA routing and DPLL selector reporting
Date: Thu, 10 Dec 2026 09:07:50 -0800
Message-ID: <20261210170758.5783-1-ahmadexp@gmail.com>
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

Fix Time Card SMA routing and DPLL reporting. This series applies
independently of the SJA1105 and PTP core series.

Changes since v8:
- Put DPLL readback before auxiliary route preservation so an
  intermediate commit never writes a route the getter cannot decode.
- Cover the actual DPLL core get/set sequence in the local fixture.
- Keep disabled-input handling with readback. Describe the output
  enable-bit fix and the empty SMA1 sysfs display without a default.
- Remove the auxiliary-route extack the DPLL core overwrote. The
  rejected 10 MHz request still returns EBUSY without writing.
- Wrap two driver comments and clarify that the ART tests used
  out-of-tree host fixtures, not physical hardware.
- Keep the bind patch read-only, with no SMA register writes at probe.
  The pre-existing both-enabled case can be fixed separately.
  ADVA capability reporting and debugfs snapshots are also separate.

Previous series: https://patchwork.kernel.org/series/1235107/
Review: https://patchwork.kernel.org/comment/27456768/

Coding-assistant support was used to draft and split the SMA/DPLL
changes, prepare host regression tests and edit the changelogs.

The local fixtures exercise driver callbacks and the DPLL core with
modeled registers. No physical Time Card or ART hardware was tested.

Ahmad Byagowi (8):
  ptp: ocp: serialize SMA routing across sysfs, PTP and DPLL
  ptp: ocp: program the encoded DPLL frequency selector
  ptp: ocp: decode SMA selectors before reporting DPLL frequencies
  ptp: ocp: preserve auxiliary SMA routes on DPLL changes
  ptp: ocp: recover SMA direction from both enable bits on bind
  ptp: ocp: correct the DCF output frequency
  ptp: ocp: correct the ART 10 MHz input selector frequency
  ptp: ocp: advertise only selector-supported ART frequencies

 drivers/ptp/ptp_ocp.c | 182 +++++++++++++++++++++++++++++++++---------
 1 file changed, 146 insertions(+), 36 deletions(-)


base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
