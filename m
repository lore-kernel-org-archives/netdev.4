Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245863;
	b=SaVq6SdGcuZnJsnDWXjiuMcUAXpu6N0sVhVXsBwqxdyLQ2sWY1JwgucpIuavYk2kIboa
	 V5dzgAOccIQTro3/bpGRN0c4VDBRV+0A3YJuLH2n2hlaK3WP5TSMeHctUSVzAP16g6r55
	 LbVcL4QBQ6YBfIqk4Rnqb8GewsvdION2bijnO2A84glkeRRAMC99n6zHc7gEziqnoFZhW
	 MLYItpIiHLLBTG428Iso+J6qZbWLtPGez1vHbheqKAhhqZtRj71t8es+3GW8sMD1bgQVw
	 XGZlm0MvDn/8H+CBC6KeltL/qSXGJzPdepc44a3y6i94R3cQS9j/Ixsl64dmn2ZWaVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245863;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=wiveLyHMb78y6DYTTda1LhH/Qg1M02Y/E4fY5jjFkyg=;
	b=f5xbHPf3cnCPvA1OSjeJ6L2e7oRe/4Be0uy9mROhsFTwjkqhf69egmBBQuXHPvzbjOEf
	 G/L1cAnYyqNkJWbnzCn4DAI5crB4tUzYa0FmFC1oRYgmLoBHLwTPL1xSRBEICoLcjS9b1
	 aYxKwreSQadDFtKC54ZSS2P3MH3oZ8I0EC2lrentIGrMR3eS4935it/UaunnnIjWU1Q7D
	 yYFjr2xtSOgs7XWDiKM71ZjEfBcWxTqE26IE0eaA/Yxce/ofXfz+KFJKxGcU5Fa0LYoU6
	 4XDCLMdYuOzqRvBAQCdBFDTdDmoNWH1Eh9Cd+4mNl/kmYbWoKjGnUKSaG3eE+zCCcvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KPAtoDEy;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6180A606A32D
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 21:11:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6180A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KPAtoDEy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796245862;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=wiveLyHMb78y6DYTTda1LhH/Qg1M02Y/E4fY5jjFkyg=;
	b=KPAtoDEyeY18TWJddKcDiY1yHbZXRJHrM4qmwXG+ihKL1HWDlpr6QabfUUySDQ1rC9FvUU
	tMX6249AEY7aPt2S1fNB935YJMnqcnfoeDoCcduuZP9YkVuY7vgxEI4jSX90BK4QKS8ROc
	gATs9kdW28uQLyF33//iJoWU7V14t3U=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-510-wjMoUkTDN6ewCVEHWMPbBQ-1; Wed,
 2 Dec 2026 21:10:56 +0000
X-MC-Unique: wjMoUkTDN6ewCVEHWMPbBQ-1
X-Mimecast-MFC-AGG-ID: wjMoUkTDN6ewCVEHWMPbBQ_1796245854
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7C39718301B1;
	Wed,  2 Dec 2026 21:10:53 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.tpbc.com (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id D6434B83;
	Wed,  2 Dec 2026 21:10:49 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev@vger.kernel.org
Cc: Petr Oros <poros@redhat.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
	Alexander Nowlin <alexander.nowlin@intel.com>,
	intel-wired-lan@lists.osuosl.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/2] ice: DPLL init fixes for E810 timing boards
Date: Wed,  2 Dec 2026 22:10:43 +0100
Message-ID: <20261202211046.3007751-1-poros@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

Two fixes for E810-C timing boards the driver's static pin tables were
not written for, seen on a board whose netlist has no PCA9575 clock mux
and whose CGU reports more pins than the tables describe. The first
layout is a reference design of its own, Intel ships it as the
E810_C827_SyncE_SFP_SEC NVM configuration.

Patch 1 keeps the DPLL registration alive when the PCA9575 clock mux is
missing. Today the lookup fails and the driver gives up on the whole
DPLL, so userspace loses both devices and every pin.

Patch 2 stops the SMA and U.FL wrapper setup from indexing the input
and output arrays at fixed positions when the driver has already fallen
back to generic pins, where those positions can lie past the end of the
arrays.

Both are tested on an E810-T with the mux present, with the mux hidden
from the driver, and with the generic pin path forced, and on the board
above, where both DPLLs now lock.

A follow-up for iwl-next derives the generic pin names from the pin
classification the firmware reports, so such boards get addressable
pins instead of ambiguous numbers.

Resending directly to netdev. The series went through review on
intel-wired-lan and collected tags, but was never picked up.

Changes since v1:
- repost to netdev, no code change
- review tags collected in the patches

Link to v1:
https://lore.kernel.org/all/20260917190258.3239282-1-poros@redhat.com/

Petr Oros (2):
  ice: fix DPLL registration on boards without the SMA clock mux
  ice: skip the SW pin description on boards with generic DPLL pins

 drivers/net/ethernet/intel/ice/ice_dpll.c | 33 +++++++++++++++++------
 1 file changed, 25 insertions(+), 8 deletions(-)


base-commit: 7c13d5d5afb4ba2e8634fe5aa0a9f2bca235cb4b
--
2.56.1

