Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690803;
	b=nBWNyLkMErDHjkwSKyjSrd0AkBrzSdw1cumhOcyoUX9TYyBoJ4KqLgzSFN5CgTny4TsR
	 ZzY3VwusNBzK/27RZtWBtWHkgklcvmNQuEsh2IGay91IRO6+RmBehAZK43JmHM83wOR75
	 bpll0kL1SA52rL5Sn6VtwQt9l5MP/6saM05KbeFTzayvvzf2bAWlYb9B6x4jUSNMcAea9
	 dpQjKOs5wrsKXBPEHDY58xMgtBaI2q9OIPf+1nNJsmzY/2jfkehLnJFwMMi+2O4vw/jH1
	 QRekZIadRehAddVgiNzRoshMXcUN/ZIeVdpEe/kFzG5p2edswUO3gaZla45LabuwP+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MkMFf40xNL7/HpuCxzzZqv2HdWho6kgPQDFEcxYlmhQ=;
	b=OeALV3c3lae5FQoNnCLPQbvH+izPZS1Rsn4YUxdu7wdlDlzXKezIRTszl25YlxwukRaG
	 LHs9KlQNNpOaCYUm614rN+MyxuYBXTNB7KZ8O+oAz0iYqFQrFm1J7FGel2w9R00on4Lks
	 5O6A5eD33ZqFppCTy68usRWWozNnBn6823PriRHeuHhz8kSUK/l0UyC/IggKaeamYZZZm
	 /Hr4Jn68X3HcLMfVA9zYeiEO/wvZvLJ9A1q3Mix0U1PEcMOlmEHoRvXWqVkvtt5L7+O3F
	 P1hVM0D8e5sjaAWpB7JAm0OQNpcPYM1A8qkIcoUxfxZXQjqnNblz/b3mCBFcNlqa4mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dfh+GRfT;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913AC606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 14:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 913AC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dfh+GRfT
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b546061d58so7071811c88.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 06:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690801; x=1798295601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MkMFf40xNL7/HpuCxzzZqv2HdWho6kgPQDFEcxYlmhQ=;
        b=Dfh+GRfTovNDocpP1rD91IZzhtMl2Ntz6yjI7pt/QeX0IOFrI7Zyi2oPeh+IFg2fMg
         JrKXduBP0G6CweNZyyPGlhow6MWp8w1K9rGPcHTxas3wEDVwR0+wzU2jUFcDMXpeafIA
         3GEUyvMqqshdjqtXmQSSvHyCCVKOXn1Pt0D8at7nutaNqMz+LKdlVNBnFh5GJfte+reR
         nlmcVcPvVr8DJkQ+JROiAL+3OxSKjjRcC+5hT8HUVy6fvIPERMy9gVnzLS4dEh8UsQ6x
         QpORqRTMqxrwv3pqIHQLcHIUsELfmhLbNMLKEMUhZ0JL1wXT5mXrWsLxRBRi/AoytD09
         9JOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690801; x=1798295601;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MkMFf40xNL7/HpuCxzzZqv2HdWho6kgPQDFEcxYlmhQ=;
        b=jIkuM4ssBQsyZQgUh75uqsYhh1e9DmMpRWwqGXbnxHgX8AXuV9ebpdV+smalFumrvT
         zmjXxAFyEhUoCuQWC08FMQWvoOa5U01SfVdjYbJEbgzIb1J8ne83cTUl1dye8Qdu0Bbm
         gb2YJoPZ8TPO/mQWgi/DFSfr3TQ9H2PIXubJ5ubwP2xkqtbHT9EmgaCHad7yd/RQqAxi
         wUiWZm1WHypY2i9oCMLt7ON60YXeEbnuK7wX2Sj2134uEQ7ZnRgKFr9KqCerMbk4igc0
         AyxY8SWvCwnVDcut0sPlXtt6mupCLr1s3F+QuAnOwb8u5OT7f/rIHMKC586qdpa/4ucd
         u6Lg==
X-Gm-Message-State: AB4q+uG8W1pU5IzzZcjz3HmYSTealZlmc3Nc5pvC29dnKAPDksdkdLsG
	nqZS8cYmfTJja8G2Mm0BiRXTun/srmHKeDWm1pj+veJh+j4Sv8zPg5dG0Ho/LzleczE=
X-Gm-Gg: AZFdTZchsIFYIPtPeGRyRKhB0xI71NEtV4qh2oZfo2cFbMXPzXJOsleJoCZcwdFhNYF
	uqQzJO9SvkCohnqhsJl7TYinXVHLI1bNjX4Rt6HQ7wAlvawGbkAJFgvUdG3RkOxE5uDJCGQ/TWA
	OGXaXPhG+RSlNB9czcOIkGH8hWYDlmtG1eBZLFztToSgkfFqksKq+myY7fua8J7oIPgOnNz4RD/
	QG7vIST1GsvZaIQUeA6N2rUVkaImAZ16MeVMP70wK+R1qFcyBqluj5kcP2tTma+MA3oTMwIHOFL
	hmfgXA/bYVIz3WrS5iQPz8aeQQ/pHquvjEfzw2QJsrwPAHP22h9IR206Rnqlgu8dVrAquNz1Knj
	UlbfszGMTu+k+IoQQECHlpWjym9RC8IfTX7ZCegiG9+S/Oxo2lFxgpZX3aUuCStwNp0gtGTUUHs
	bzTltrqyD6FdVS2AnviYlgwHihE4uyCreqiIgaHcVOwE5bHNOHtbvFeC49pqn8ZOctDCxAOskNO
	Lvf5J1ShdxA/fx02WEi4ilamaFtC1Ae/+wlnJ4FLX3n2mDkmyechhrQzMr28nAtYnGtYHovwpcA
	by2W/FXZeVwOJz673Soj7PmNVfuu4iLRoaI7zF0McXslOWojkWGQtWjW+y/h7s0VF0K21gqUvVS
	f2IjmX6JFh6jtS6N4OJZl2Jsz0whhH4h2ibaAayiVT6XDnbkGTq36FkeW0hmexSD94RclJ9oenI
	fXY+iQa5AOa3IWW7jStSlGepD5EFlB+WlvxgUDWsQ=
X-Received: by 2002:a05:701a:cc85:10b0:1b6:2b65:a582 with SMTP id a92af1059eb24-1c1c1a16ac2mr1377554c88.11.1797690801474;
        Sat, 19 Dec 2026 06:33:21 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm6618767c88.3.2026.12.19.06.33.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 06:33:20 -0800 (PST)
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
Subject: [PATCH net v10 00/12] ptp: ocp: fix SMA routing and DPLL selector reporting
Date: Sat, 19 Dec 2026 06:33:06 -0800
Message-ID: <20261219143319.46964-1-ahmadexp@gmail.com>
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
independently of the PTP core and SJA1105 series.

Changes since v9:
- Record the earlier sysfs/PTP race in patch 1's Fixes tags and describe
  the wrong FB and ART selector writes in patch 2's changelog.
- Narrow patch 4's subject to DPLL frequency changes.
- Make repeated direction requests leave the route and enable state
  alone, and commit ART connector state only after a successful write.
- Clear both routing registers on explicit disable without adding any
  register writes at bind.
- Advertise ADVA capabilities from the selectors and allowed directions
  of each connector, preserving frequencies available through output.

Previous series: https://patchwork.kernel.org/series/1238879/
Cover review: https://lists.openwall.net/netdev/2026/12/17/893

Coding-assistant support was used to draft the SMA and DPLL fixes,
reproduce the reported issues, develop the local regression fixtures,
and revise the changelogs. Patches 9 through 12 address findings from
the v9 Sashiko review.

Local fixtures exercise the driver and DPLL callbacks against modeled
registers. The two new fixes cover disable and rebind on all four pins
and capability checks on both ADVA variants. No physical card was tested.

Ahmad Byagowi (12):
  ptp: ocp: serialize SMA routing across sysfs, PTP and DPLL
  ptp: ocp: program the encoded DPLL frequency selector
  ptp: ocp: decode SMA selectors before reporting DPLL frequencies
  ptp: ocp: preserve auxiliary SMA routes on DPLL frequency changes
  ptp: ocp: recover SMA direction from both enable bits on bind
  ptp: ocp: correct the DCF output frequency
  ptp: ocp: correct the ART 10 MHz input selector frequency
  ptp: ocp: advertise only selector-supported ART frequencies
  ptp: ocp: leave SMA routing unchanged on repeated DPLL direction
  ptp: ocp: update ART SMA state only after programming the mux
  ptp: ocp: clear both SMA routes when disabling a connector
  ptp: ocp: advertise selector-supported ADVA SMA frequencies

 drivers/ptp/ptp_ocp.c | 292 ++++++++++++++++++++++++++++++++++++------
 1 file changed, 251 insertions(+), 41 deletions(-)


base-commit: 48a871a505d87c116a7b9d88d74b9b0cf4e9280a
