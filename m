Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689736;
	b=X4v1Qem/+1fQA4qNlws/6727qL+BpxxpXxF0Y0wO+aR/I49WeIghIitoA8VuXgl+xqwp
	 rhc2dK6TUtRwhcU0V+Y8MUQ3KTbN1gpXhIPNRVaOkP7SmEnTk+rnFargjrTZ9xEOtuqzX
	 /Qv3sS4SMhiLyeShtBH/H24lCUSDhLqZfawsEk5G7YG4coeIwYNPKszOiY9U6mk0GUYFQ
	 Y5X0E2z6UzAOP9dHpoKAvTME8owIfXlp6VKFBSjJDltZ/bk4EjQXGQNqq+s3gGz77cjC5
	 VBocKVOmdTeqdG1OvGo1xdNAScW3QveNYP0OO0pNfXXaCjH5GExPSswn/q5qE9OMtgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Dxkr7JxQV8ZV0m3pECGOgMxnGp9VUXcwQGQYWD1bEds=;
	b=5UqOnWQEJr8B3EmDXbpROTKS5GBZPUgUiuymPNUSs+1n6Zetm+i0WYIxQuj898WrE44m
	 7lSlTgEr9Tdekz9eFQGoJZ8Mi8kZVm3FcfUf5q1k201q/5ZMtB23+IsF8rBXqf2hsfmzf
	 Kd/eMM6C17YN4uZPi7dDF6C3CecU7U8Rw9y6eVudlKzpyhUgNGnBLNdnuZ7LyELpTR6es
	 rW2PxYKhSnuodA8u9oW2u72d0raIJ7eVS6I1czST8v41eLxuRNFvw4EjHeTxag0gKBj+d
	 lRZTA+cdLZx8jgO5XwXho7hXy6FicmA37XyitVBrSLVrKpUQrRAnwIXqO5k3mjg6EzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XNSOKhw9;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D88D606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 00:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D88D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XNSOKhw9
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d60183f9so287664c88.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 16:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796689734; x=1797294534; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dxkr7JxQV8ZV0m3pECGOgMxnGp9VUXcwQGQYWD1bEds=;
        b=XNSOKhw9tqWmxmqfJGAi/10OplcrQrFZVUzfZ2b9znmoe6DN+8SjWl+2eZiSEA3vtx
         wpozMLvvj67gMHhlHISUnDMqBHsqXuu/X+7LirbUtzF7hjijXoWRsS3Z584ycQvu5jNE
         KmA1co+QuVtnj7KXzcu7YO4Zm+FGBnprkxPUfgpTBP7XhZ8BQi172d60UEzX0EGSLUy8
         zQdCM8RiipsM1vBTuBgj7GpOIg9Dw506paFBqE4eo+cOF54QWFbeWeKFNsE4r+21tOz9
         2tWEHzWSyYxV/QBfGFHKjwNuk6LywA/ohwvBRE9bNr/5/n+fZ04rdISQgjTqEX5rv3DE
         PN5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689734; x=1797294534;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dxkr7JxQV8ZV0m3pECGOgMxnGp9VUXcwQGQYWD1bEds=;
        b=c1beySK0UFKrv+9E0+f4hezWIoLtIMtRqmw1QXyhceeAHGBbQX7nUw4fHlSz3LQx8d
         aaYypxS0p7yCEd67Gaq5kEjV4cPBm4+EDke3fCLWjr2/HRoYv68Qc51N6gQ2q3YEOx/u
         UtQoAGPs4JicUYG8ZFd5EcV2c0nKo1Fnya/dPJlNyuNqfwWDl7Wdnls0kojl8M8zN3ke
         iivQ0OJXFDVceNlDkiR/1uZcgKwbNpJZ/j6Ns3pK1mT+s4OdGgqBCiN8HmqcYK1LmTgr
         uV02h3WzakcN98huNjgrU3dEl0YaD5r4wGv16l550ATf0aLYW0ai1yxgCOLdXNqAVAUm
         0aJw==
X-Gm-Message-State: APuU4Z93UiWfIFjsa0ODJ28iZEzi8IV0Uh26IEUabQUOO/ZEpWwHssXD
	TBlg7sY2N37f/GY51Lykc4Z+Ku+LQZDWtSdLF2+SUaap1oPlc8PqMAA4Xv4qYkXsL58=
X-Gm-Gg: AZFdTZeUsNofymkT63J6m/teFlLD9LEaSwODGJuh2xMehfqPDMTEbefP0Tjp1QjAroQ
	LUEZR+IWgoNXmhHGYtwlBSPNWd2oOGaKz2lMYu0iOVnQ6getyZ4qUrrmC4EFXZzcOHhs1gPdLXQ
	d2tqQf664YHD8DPPAZCUt/Y5vRC4cBEMjKH4uqllQEKUCnT/QMilkV2vy0ErajDIe/WJcLy5Cc8
	Rv5iBkA8NOA5Nz5+LU+ea8yWH6pQbQ7mWuIQn/a0wu5z+jPrjB0rge2tSz7W+XhKYTy+E3CTxsO
	sIzE08Tba4+lVW+KH73aL9SNVuehRcr52iZlrWytdGIOvgnl4mL6gUnGBbWbXf0jL8dakAzc3X7
	WGz3+A421nwef+v4puI4ZeameoOgCKCNDqvTf1twcn5w16Zqx4zsFSXMeevV3WvyeXmi6VkuwF0
	MGj6lvH/8Y4qz08BhoJN9E0QDadBJQfUxXPTVc//7ajFvgwpsk/LV5JqPdRrEf+Z2ybbpSL6mCv
	h6p+a57OB41Cr+yJAduycPuzGWU5sG8coc9xxM4XzGLvGDxAPZcianYDlghi5vRdqI07sdOOMVN
	rYLvg2GKPHJgrOhTdxycRcoXOwRjBqv+U7SjccoCGVdfkqOpRj6D/NhlVn1Dy/NVdOrhjIZPOmV
	pOadYouaCbwpiVfa/12KgNq+PLrfY+1cMBEJJi5y0O09SAyCsSdm/nQMs0THhFql8N+SYgxqO9O
	9ihYIONSZ22JwKwSrp6tg=
X-Received: by 2002:a05:7022:438d:b0:1b5:c1c7:6a48 with SMTP id a92af1059eb24-1b5d72399b2mr19127308c88.26.1796689734497;
        Mon, 07 Dec 2026 16:28:54 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm36201550c88.10.2026.12.07.16.28.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 16:28:53 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	horms@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	olteanv@gmail.com,
	andrew@lunn.ch,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v8 0/2] net: dsa: sja1105: preserve the PTP_CLK pin function on disable
Date: Mon,  7 Dec 2026 16:28:50 -0800
Message-ID: <20261208002852.27463-1-ahmadexp@gmail.com>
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

The EXTTS and PEROUT callbacks share the PTP_CLK pin. Disabling one
function must not switch a pin still used by the other function.
Keep disable behavior independent of the mux selection.

Changes since the mixed v7 series:
- Split out driver patches 1 and 2 as suggested by Simon Horman.
- Keep the EXTTS code unchanged and carry its Reviewed-by.
- In PEROUT, select the pin only after validating and programming
  the timing registers. Do not add rollback after the start command.

Previous series: https://patchwork.kernel.org/series/1224818/
Split suggestion: https://patchwork.kernel.org/comment/27445059/

Coding-assistant support was used to revise the PEROUT patch, prepare
the local regression fixture and edit the changelogs. The mux ordering
follows Simon Horman's review.

Validated with standalone tests that execute the driver callbacks
against modeled SPI and clock operations, and PTP/SJA1105 object
builds on x86_64 and i386 (allmodconfig/allyesconfig, W=1,
KCFLAGS=-Werror). No physical switch was tested.

Ahmad Byagowi (2):
  net: dsa: sja1105: keep pin function on EXTTS disable
  net: dsa: sja1105: keep pin function on PEROUT disable

 drivers/net/dsa/sja1105/sja1105_ptp.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)


base-commit: 654084d994427e8c77dad06a906f851b4c1759c3
