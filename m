Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328509;
	b=XNQuq68Na/gtwNkop/bUZyGKNKOpVThMOG9xuqtwtC8bjZ+MSYnFhiiAWteJBrj5qtM4
	 tazR2fxDGelXtEp3Ow1CTaZLKpmJGf/HDHdFcQVoKhKjnT+0MINsj4zzFHddbA6ijZqZe
	 9MSiIhWHZwUQY5XODNTLRX05lxZeIJXwNwbVYcHltqp1EQgPqvRIhgZRiAAJTiqf9tD5n
	 8I3ZAlxR1wmqr0i01Z/OcdA3oK/1fRsw8iueF84wZv+uCrpOYMO8ztdZzN6S7iw63ttfA
	 e8g5vITBu8kzUPXPEjd4EdYkD8ex1Xz72E3mdpU+9ahK18bXB7J8bHz+dfmhs56TfZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328509;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=PVGJWxZ2gBJ0ShJfWcszm9UJ5mX/r0f9DzIDxT7D/0k=;
	b=T/gDr85eub0u7whbq/MdJG27Q+QYSKkb3vPNku2NO/AJpxFS+ArXzqC4LMeqfBpV3L9s
	 5L2RjKak2gJCFK8UuBB/bMSFRAgvmQNF9yc9k+l7/wCHDcsmVFh+6AkCgqIv3VvUVw7uL
	 VgOCPzWvT7LcB1OWmVLzqmktSDk+zYxmL8G4zOokX0jHkDDf4UWjyNz2fZ11W6ywczyCQ
	 f/v3Amzxo43u65EGOo4U2WODwEXxDFbQsnfEe+Jy4M8P48K3tHOa5u7jyJ3Nv8MPy1VKa
	 4x4+k+SCHzAkrZmVPneqg23G8u+37P4ZaCMvtR5o71tMHuVoTp1342Dr7CBIsAcrfaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=h2RqFFq2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C260D606A327
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 09:55:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C260D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=h2RqFFq2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797328507;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PVGJWxZ2gBJ0ShJfWcszm9UJ5mX/r0f9DzIDxT7D/0k=;
	b=h2RqFFq27IPlupVgMvS5vb9tqLs+l+rK6bZqd69E4OP7NXNLVcZHnhc0upfzzXXoxLvvGT
	lzvt7BqHELZTF4nwnTcmkb9+u4cMhYM//UMnrTaUOUGa0wW5+4w3lkdfQL9DWbCOkifIHw
	zrcSGTeYJfvpMSIbtSRIpdbYOPYZTso=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-82-t4BG1wCvPEKN8dz6eIeGcQ-1; Tue,
 15 Dec 2026 09:55:03 +0000
X-MC-Unique: t4BG1wCvPEKN8dz6eIeGcQ-1
X-Mimecast-MFC-AGG-ID: t4BG1wCvPEKN8dz6eIeGcQ_1797328501
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 47D37180047F;
	Tue, 15 Dec 2026 09:55:00 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 20CDB420;
	Tue, 15 Dec 2026 09:54:54 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev-bot+sashiko@kernel.org
Cc: Petr Oros <poros@redhat.com>,
	netdev@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	shuah@kernel.org,
	rdunlap@infradead.org,
	jani.nikula@intel.com,
	vadim.fedorenko@linux.dev,
	arkadiusz.kubalewski@intel.com,
	jiri@resnulli.us,
	ivecera@redhat.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v7 01/14] dpll: dpllsim: Add simulated DPLL device driver
Date: Tue, 15 Dec 2026 10:54:47 +0100
Message-ID: <20261215095452.3030986-1-poros@redhat.com>
In-Reply-To: <179686145546.3148.2200595601047396201@kernel.org>
References: <20261207120849.1074905-2-poros@redhat.com> <179686145546.3148.2200595601047396201@kernel.org>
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

On Thu, 10 Dec 2026 00:10:55 +0000, netdev-bot+sashiko@kernel.org wrote:
> dpll_device_get() deduplicates on clock_id, device_idx and module
> only. So if userspace writes the clock id of a built-in hardware DPLL
> into clock_id, dpllsim_dev_deploy() gets the hardware driver's struct
> dpll_device back instead of a new one. The documentation describes
> that setup as supported. dpllsim_clock_id_in_use() cannot catch it,
> because it only looks at the other dpllsim instances. Your own comment
> above that function describes the same aliasing, it just does not stop
> at the dpllsim instances when both drivers are built in.

The mechanism is right. I ran it with dpllsim and a second driver that
takes its clock id from userspace both built in, netdevsim with the
DPLL support of the follow-up series. With the same clock id the two
got one dpll_device, and the one that registered later overwrote its
type.

It is not new with dpllsim though. The key belongs to the DPLL core,
and a clock id set by userspace is in the tree already. zl3073x has the
devlink parameter clock_id for it, which
zl3073x_devlink_param_clock_id_validate() only checks to be non-zero,
and after a reload the value goes to dpll_device_get() with
THIS_MODULE. I have no board to run that case, but nothing on that path
keeps a built-in zl3073x off the device of another built-in driver
with the same clock id and index.

Either way it takes root writing the clock id of another device on
purpose. The selftests cannot get there, they skip a built-in dpllsim
and hand out clock ids from 96000 up.

> How do you want to handle this? Restricting DPLLSIM to modular builds
> would keep the module pointer distinct. A check in the deploy path
> alone would not cover the case where dpllsim goes live first and the
> hardware driver probes afterwards, since the hardware driver would then
> get the dpllsim device. Is there another key you could pass to
> dpll_device_get() that cannot collide, or should the core help here?

I would leave the series as it is. Two built-in drivers with one clock
id are for the core to tell apart, a "depends on m" on the simulator
alone would not change what happens to the others. The sentence in
dpllsim.rst about a clock id that a hardware driver uses is true while
the modules differ, which is the build the selftests ask for. With
both as modules the same run gave two devices, and a lookup by the
clock id answered "multiple matches".

