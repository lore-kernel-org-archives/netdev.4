Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798907417;
	b=obTwGpl0J1yTLg6fUswFDuevoNDfg5pCt0YKizWXYNXhL7DyLPBELCePgs6af0VwGucT
	 GXEVWUV1FU5WcPm6Gw8hICXqZGeIZ6TPMI0AkNgc+Xoftsohgt2ZfuFH9A9JWrGKj9VLt
	 8whwOhacAmoN2G8/fkEEaSTvluggthXUiTU8YXlpi9OB4wIsR57XJocmKbG6NgleG5pEM
	 u0lI0qiEkn5th9X6IyEqPBRUywu/YRdh8xmw+ouOeXRxd16aO0hmtmrxuh08kJcT33LrX
	 oLPbc8xg0yW0qNzhIK6Xv+AfreywGraHwhOsfKj9QnHFj8DhQn+RxLasPDh3u0KTIvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798907417;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MT1Y3alCrzWP9mjgn+cI5TuEtCKMPHjOvncLSqyQiHE=;
	b=eyTKS4bzKS5eneK27zdet99UlVeJesLXjeal0l+39c9ad8F3iqmN0hANunHwbfod3KiQ
	 HZvqvYGA7AtnroSfAEfAAoUtzNwNT79nC0VMOSRUs3gTMCw0KS6aaCLb7nLbE2HDWla6D
	 UCavpKT42gQdvbqnqDwY+EBfCFqV/yVNukLKCENAd7pJKtOQ2EWiULNrp9HbqTxOFpiMP
	 NwwtfLb9G9fwFmWjy7e4NLn3/7KFgkr1Lh3n4RGseIPlWilPKvkdqM/hhiX6Hx6UKI95z
	 UWsinEoFiApwonfHrSNfSbrRy3MAMNnDRYsfWEBDsA8WAHYF3gTdtf5m0395ExF+x5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JscElu0m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1648D606A687;
	Sat,  2 Jan 2027 16:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JscElu0m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A9D91F000C4;
	Sat,  2 Jan 2027 16:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798907416;
	bh=MT1Y3alCrzWP9mjgn+cI5TuEtCKMPHjOvncLSqyQiHE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JscElu0mWhapuJfbwbKINlN/OGRv0BzsuV7mSynugnqrOvtPijmd2fJvWn5GuHHLz
	 Rg+5piaNzwOaTcG/0HyaZmVM7qaeizYO0l0HDmqlngNag6jN3DZkn3nHHVVMLyZNO9
	 b9kXSrYefiyLvek6675aUGApkhUjrPI5kXT1R4YxhjL3rypfNnTx4NZG2HDBiKfHf2
	 FvN1EgErtJu8qw9fbTyt8oLTqh//EOWHrLENsC69EwcN7MTCETnptwEzBMTnJnoF/v
	 ym6rOoQPjdzJ4VeSwoFn8K0Nz4AAEjiTVG0yinaxXLUhUvu0uRV8JX5did2o/WIXBZ
	 y6cjBTw81TI1w==
From: Sasha Levin <sashal@kernel.org>
To: Robert Kolchmeyer <rkolchmeyer@google.com>,
	stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Pavan Kumar Linga <pavan.kumar.linga@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	Joshua Hay <joshua.a.hay@intel.com>,
	Emil Tantilov <emil.s.tantilov@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Kevin Berry <kpberry@google.com>,
	Brian Vazquez <brianvv@google.com>,
	Madhu Chittim <madhu.chittim@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Samuel Salin <Samuel.salin@intel.com>
Subject: Re: [PATCH 6.18] idpf: avoid calling get_rx_ptypes for each vport
Date: Sat,  2 Jan 2027 11:29:56 -0500
Message-ID: <2027-01-01-1-daily-reply-0005@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230182504.1117948-1-rkolchmeyer@google.com>
References: <20261230182504.1117948-1-rkolchmeyer@google.com>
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

On Wed, Dec 30, 2026 at 10:25:02AM -0800, Robert Kolchmeyer wrote:
> commit 822cd0923344f03bb568f8a675fd1b955f9e858c upstream.

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
