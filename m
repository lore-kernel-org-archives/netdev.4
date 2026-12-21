Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.93
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797824535;
	b=Yde46+yBruBvC/yoqn5LF4nID+CLzRBRUzndjzf4fHjQag0JGjR/einLbYVrDcCVZ+Qr
	 pSORo/R2d76musuBgx0Er8zIjYJ9q52Zuyg+IPvDs1kOxvd3n70dEGfJarEkWXkyOwZW/
	 h+HAinfCAhiJxvVgZNMHaIdt9eHcWNFi/22v8TDSYoJ322pm8Ws+5r1Hdo/i1JhmWs9V2
	 xVi1z+JQQKX0WjIerDXSh+LWf4Yj3PWUHrqcCzGrLsOldK2ppquXjagAHdyhZar2HS1MG
	 ru0+vN7HoOLPootEtYNNPKPbGbAU5kmEYVeQFlvvaUxWWdeOyd9PdEQKG5Kcs9o1xxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797824535;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AuCsEoYxty7okMPBF4e2OmHHjIFFzhUr3y7T4ZxZKYg=;
	b=zmaVZAtRAp+WJ7S4p8WRVYaXAGrE3RQHnnvz92zp/lhc3oPH4zSy+W9XbcTePlgTV+8+
	 Lp2rALpnqJL0FK26Ggo8GPaZznQE906qoVmLUm+CbYNZIGghVbrSNHP7O72ha05PTjAZo
	 UtjgpiftWpP4KNrS/9InOuC+OfDCgrh+HiUbMYPaJ0rnEzv1D1oyELy2W8xnfeiyG8he/
	 asqi8fqMlvbrZh5S5OTonIgCmBQnd8pPWMpaYsSxOTnKDi+ktnOHR9UrdfDnJXRxE4l1j
	 kmS3+4hrFKxeszXNRvBTkpvFbCbdRUWCvOqZpS1FnDFhr3OnAmzfOKIOpd7Gi86TvrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DdAaRMQT;
	arc=none smtp.remote-ip=95.215.58.93
Received: from mta1.migadu.com (out-93.mta1.migadu.com [95.215.58.93])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C181606A333
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 03:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C181606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DdAaRMQT
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=q3d7JGWF1zfzno//7G2dul9TNgSEiSBVtgl2vKND/VI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797824527; v=1; x=1798429327;
 b=DdAaRMQTDhzxEGvOC9zv+TbEbul8Wo/QO7BZbt0wvoAjfe5HudDIIEGGdPPjMEPFbw+vzYc+
 ygxh5P8eQLtkvLut6EVjRsqNjHuct/R09fmDGDZMolnv6fHSR4gMnT4iiOK6Ea/B694TmKAAYVM
 Edh2cRNtfdv0p3P0F6/ocp8g=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 36878adea34beef1;
	Mon, 21 Dec 2026 03:42:07 +0000
X-Mizu-Trace-ID: 36878adea34beef1
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Yaohan Li <shunsheng1218@gmail.com>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio Perez <eperezma@redhat.com>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org
Subject: Re: [PATCH] vhost/net: drop the second grace period from vhost_net_release()
Date: Sun, 20 Dec 2026 22:42:01 -0500
Message-ID: <20261221034201.3484251-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179782335112.43049.1273559409760489423@gmail.com>
References: <20261220-feat-vhost-net-release-gp-v1-1-a9609d0983d8@linux.dev> <179782335112.43049.1273559409760489423@gmail.com>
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

On Mon, 21 Dec 2026 11:22:31 +0800, Yaohan Li wrote:
> It would be helpful to explicitly mention that vhost-net initializes
> the device with use_worker=true, which ensures that the synchronous
> worker cleanup provides the required grace period.

Agreed. vhost_workers_free() returns before the grace period when
use_worker is false, so the patch relies on vhost_net_open() passing
true to vhost_dev_init(). I will say so in the next version.

> Have you also verified the existing teardown regression tests with
> zerocopy TX enabled under KASAN, in addition to the close latency
> measurements?

Yes, on a KASAN kernel with vhost_net.experimental_zcopytx=1. A test
program queues 16 TX packets on vhost-net over a multiqueue IFF_NAPI
tap whose traffic the host forwards to a dummy device with 20 ms of
netem delay, so the zerocopy skbs are still in flight when the vhost
fd is closed. A second thread detaches the tap queue with
TUNSETQUEUE/IFF_DETACH_QUEUE at a random point, so tun_queue_purge()
completes zerocopy skbs on that thread as in the scenario of
803b45f83129. A test-only udelay after the ubufs reference is dropped
in vhost_zerocopy_complete() widens the window, much like your
fault-injection module.

The last row passes sync=false to vhost_dev_cleanup() on top of this
patch, leaving no grace period at all, to show that the test reaches
the race:

  kernel                 closes  callbacks  on detaching thread  KASAN reports
  v7.4                      300       4795                 1308              0
  this patch               1800      28758                 7635              0
  this patch, sync=false    300       4791                  541             80

The reports in the last row are use-after-free in vhost_poll_queue()
and vhost_vq_work_queue(), called from vhost_zerocopy_complete() under
skb_queue_purge_reason() on the detaching thread.

Thanks,
Qiliang
