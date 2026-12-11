Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017234;
	b=q0AHY/hika5wuq/XPXRLh/xlvdHpr0w9MO6n8aIWhrZLK7mHzFWuD6M64ayzZPmp0ZOu
	 yBZgq/8LYoZb8VoTQAYWSM8Lz5Sr1OeD4MZaBImbUxSRnSoMuBJo9kZZ5FGhYcMCG8dUL
	 2gZUdgyErg5Hr43obRKewGcMco/OkDBz9Qo/GxonL74TM2UvQ9STvUj4R7UW979vp/QtM
	 EFn7rj1kOhZEryHYOWomp+ZbjKKKHAEypbULN7uDTZwkJDtfXGNwtxQz4nao8rs5PbYMc
	 Wb2WFpkNrv4VYXN5Jee6ZNX3PlQ4l+/YW+J7XQSqnMqYgqowrUO8A2dR3QfHBaiv7zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ROJ30Yq2rRxUJxm2Kw9A9KMEdtmEdp5STZ8728bajuA=;
	b=U7TNX3c1jhQDpPzzYM3qT/oMDbKdH60X/DRizfQJU8BP/qM7Zn0gzR0kmeOo+GRQVrej
	 0FEWa/aEkA4YdQvQqQjhoNCQlWTIgQLFwlCfFTLoGsQK7+J4X+D2lxJxeR/EOZlkImBQq
	 75agCF5SiPEC7nGdW/HoYrntPC0qO/2Jn35LIEU5LNGOZ6CzLvp8Aq4l6Eq0SZhE7GS/y
	 28JuQmd8fI5bgM5BzWDrubJo+Fdp/TvO2mxWaLAV6FqKadnTGj/IMJGIeLx/ESTrGZqnx
	 EgIk0lcMYdHqqacHEuXgro8sThSkTa9waNnVKJzCPfd9LbIfTIV7FRjmgP2VHK4gaAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yGfno7G;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E3DC606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 19:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E3DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yGfno7G
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so548439a91.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797017233; x=1797622033; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:user-agent
         :message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ROJ30Yq2rRxUJxm2Kw9A9KMEdtmEdp5STZ8728bajuA=;
        b=0yGfno7G/R+FWQoWKGwMhJJcw7hmNOAHVKwQdFbGXtYQ6vMjGfZQo1CA6oPUKxziN9
         Rc04DCGx9n/umBiqz9rYM+YKMcYolHQ4cu9Vjs7zs9eWErPSbV60lCRyVhsT4ws1r75Z
         HQaoA712WmEy8Xe7StRQAIQz1vZM2F1EjQf/EsBox3qirvHCrRmYfHsalZkkaN8o7JOv
         3eyuuarBFRDyIqsEaTqH/W/eXHROcacp/EEdqI6qO/eTNCuyVOOHNg6cMVsbbiygkUjO
         ZA9Bz8XtDyYxKW4RTtYtOEWOtlg1vxSm2+u+iifdKqVHN+GuhB8ulANE5NmqxORwZhEb
         qnqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017233; x=1797622033;
        h=content-transfer-encoding:content-type:mime-version:user-agent
         :message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ROJ30Yq2rRxUJxm2Kw9A9KMEdtmEdp5STZ8728bajuA=;
        b=P40x3AJQXUH+WEs6Uy9TxpnycdU5A8eSQPi5tbWOALVfmKfMEFEh1E/N8Ul4DmOX0M
         JZUYRYOVEXJCTcko7isvK8jmlrNIBVtf3h+OzhyNwWBnYEOZnlMRuLzfaO+0S5QvaRHj
         yy0FICGDP9hYl9Gf7aRTEyscWjT/seRKT797Cd7wnjyztQHBWJ/komdxUEasBpPK36SN
         OcIv/V6radBkdJbaoncBa/YHDGee5sL6rynT7DqIoJATd8tL5PbPowKRT1XYGOglDCoJ
         dI+d/1KIeb8iomWh3pv8bGSAlXNB42twJDiB+UTvrrs3H6Uj0O+CFzHbj3Lp4Ufo9cHx
         vJvA==
X-Gm-Message-State: AB4q+uEQ4/d8FB1TjsUdnAF+14d2SQf3ZxazPxTTXLSvX1fy7omL+D+5
	NzMbCRfrj99IdUu3JdCFXSCJAx04fTnnv/kLf3spwACuo9QyANE1+MOe
X-Gm-Gg: AZFdTZduONc+0exJ4vNJGMKEsKgmT6elsA+Yxoz+rBnCB9bqybdkkr4kY7DTemOPY8i
	F7EiIgwAf/wTMUE7zSgZELhysQGqK8CoxDh2GEVCxdhfON4aIdqacv4h6ObqnHwvUOKcGsawSeY
	QgPcPeycjfQkJvhyRFI4wJUVJrvNqQXCdI9CKZ9BCZqkhm52+awPFXGAOji3itcqezKQGl03z+g
	iX7qLiRv826RC6BI8NUUkTotuqQvyNUhv3/OCloF5lOwLy431FC1Kb1ErAH7oHdegRmG1Mb5oOE
	EefisG3l10sW2NAQPWHfKH9ZsrbCN2f2SVCdydff8jcrzhfSwweDAqSJcl48tcyazavfp5hEOB3
	6UZkmXbCwwW0nnKF+KhMlmjj0JzjV/mKhNNOK1UMddnD1Z8Q/dMzbZbxmsmOarg+46/2yoc1cSZ
	eEAH69hiWWlNDSExD2jtmDu0yK/NnQc6tN7BUgtKtb56LmWp5NllYdCbYNfTYTHvMHvxY9l6eyA
	O3Ks/vb5BEpw7SI4zUAGQj654yqHd97ALYLdnT1dFlMvgNz6k1GLO2X7Q68VEpXwCLUctQ8DUUZ
	gHnSXJprvOMKkZuoJwJ5RwL814WvdWj3RZ7dLOzywayAdOi0u92Z5NI4FvdB72mPWtANmzM6MkQ
	85PqlosbA4yLHD7CQV4E5y/hhYxTpilcBP2EqEbM/77sitQ==
X-Received: by 2002:a17:90b:1ccd:b0:3b5:32db:12b with SMTP id 98e67ed59e1d1-3b8ba7f2c6bmr3089129a91.22.1797017232800;
        Fri, 11 Dec 2026 11:27:12 -0800 (PST)
Received: from ahduyck-xeon-server.home.arpa ([98.97.38.201])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e9298cf0desm333223b3a.23.2026.12.11.11.27.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:27:12 -0800 (PST)
Subject: [net-next PATCH 0/5] fbnic: FW mailbox response fixes    
From: Alexander Duyck <alexander.duyck@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 horms@kernel.org, kernel-team@meta.com, kuba@kernel.org, pabeni@redhat.com
Date: Fri, 11 Dec 2026 11:24:57 -0800
Message-ID: 
 <179701687884.268913.17750237306935361223.stgit@ahduyck-xeon-server.home.arpa>
User-Agent: StGit/1.5
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

This series fixes the handling of several FW mailbox responses found
in review.

A FW error for a coredump or QSFP read is no longer treated as a
mailbox parse failure, and a failed coredump chunk read now reports the
error the FW returned. Short MAC address and QSFP read data attributes
are rejected. The first patch keeps the PCS and RS-FEC counters from
adding the value of a failed register read.

Tested in QEMU with the fbnic device model and the FBNIC FW.

---

Alexander Duyck (5):
      fbnic: Do not accumulate PCS and RS-FEC stats from failed register reads
      fbnic: Do not report FW read errors as parse failures
      fbnic: Report the FW error for a failed coredump chunk read
      fbnic: Reject a short MAC address attribute from firmware
      fbnic: Check the QSFP read data attribute against the requested length


 .../net/ethernet/meta/fbnic/fbnic_devlink.c   |  8 +++
 drivers/net/ethernet/meta/fbnic/fbnic_fw.c    | 39 +++++++++-----
 drivers/net/ethernet/meta/fbnic/fbnic_mac.c   |  4 ++
 drivers/net/ethernet/meta/fbnic/fbnic_tlv.c   | 51 +++++++++++++------
 drivers/net/ethernet/meta/fbnic/fbnic_tlv.h   |  2 +-
 5 files changed, 74 insertions(+), 30 deletions(-)

--

