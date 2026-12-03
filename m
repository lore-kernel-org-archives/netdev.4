Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295359;
	b=rGOQRny2dceVuhB+4ZwBzOS36G8zIGkbddRBIhPWPQoBieUHGDQfXD27djssQT+CqG+K
	 aCaWMVdTA+hkdUIkjD064xYBPJXRqRKzcYTD7k2jNFvc0L1KQDNx6dQw7rqAkGeiz6Hh2
	 VhRsRb4ZwQ5FZsnPUxXsnoHwf7mhdsgtXRcNP38IBo+EmOv5pnYYKcdeS5jfzrQjorkys
	 zprg5WzOXsJ+BmfI1HhXkVd0OFJmINn0dz7mZHmQO2J8YMA0eUsM2K1fVdSJM5zAhe9Ws
	 jPLk7D747J780f3Dixxa9Vx3suHdiP6sMwrNHLWTEiv5sB49JvJ+yoxU1V0LdkLTI2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295359;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=Cs8rOSmcjuowtvgjvyxxmOPSQaQfzo4yYcjDC7xqAT0=;
	b=E/yIMuLisgA4qoCZSi0o0anbveYqq26T6mChe0fReMa8Pl4SLiIJYdfAnEH1WYM9ynZv
	 yhXZrJDo7sPA16wsRB6g+6ZIy6M0JGK4WuXUWGdd4+FkWxBycBhMXHSyFpEjWcrMmdays
	 JPHVP+C6dLz29IfBQbOIzrFCnNmZq+qdHm49aghgGfLnt27VBcdIk1r+mczTBv5y5bql6
	 hPemOeYaEYz+pHia8U7s0oZTx15IX3UAUpLUvcgaVoztzT6RULwQiUQMpNzOg7GQbnWSC
	 NEz98wltoEppDsWMa/tlCi0upqhFVv+V7Kcvt4/kWgH2fAwdB9j4bBjJtPbtFxFDznA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PLxu0Fl+;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEBAF606A336
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 10:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEBAF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PLxu0Fl+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796295357;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Cs8rOSmcjuowtvgjvyxxmOPSQaQfzo4yYcjDC7xqAT0=;
	b=PLxu0Fl+1ab+8Jefd1xQQmwA9svlj458dvkNq7B6gxp81LUGgcjt2W5Y8+IXLs1CWdyERd
	a/hotxMegtUOQgUtyd/tTT9gmFGAE6fWDMIs92HcK05tMsHpgjTL+x2bwg3XpQmCfLJ/74
	6q7D+hJm0ZIaPuI6oJkr045l415mHmU=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-681-cQJzns2TO4ihNEk5oyVLYw-1; Thu,
 3 Dec 2026 10:55:52 +0000
X-MC-Unique: cQJzns2TO4ihNEk5oyVLYw-1
X-Mimecast-MFC-AGG-ID: cQJzns2TO4ihNEk5oyVLYw_1796295349
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 65C6219774F4;
	Thu,  3 Dec 2026 10:55:49 +0000 (UTC)
Received: from [100.91.101.41] (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id C7D95B8D;
	Thu,  3 Dec 2026 10:55:41 +0000 (UTC)
Message-ID: <cdc7fdcc-8a68-4170-92d0-94d687b7932a@redhat.com>
Date: Thu, 3 Dec 2026 11:55:40 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v7 1/4] ice: stop the service task before the PF is
 unloaded
To: Petr Oros <poros@redhat.com>, netdev@vger.kernel.org
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Simon Horman <horms@kernel.org>,
 Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
 Grzegorz Nitka <grzegorz.nitka@intel.com>,
 Paul Menzel <pmenzel@molgen.mpg.de>,
 Wojciech Drewek <wojciech.drewek@intel.com>,
 Marcin Szycik <marcin.szycik@linux.intel.com>,
 Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>,
 Alice Michael <alice.michael@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Jesse Brandeburg <jbrandeb@kernel.org>, Patryk Holda
 <patryk.holda@intel.com>, Rinitha S <sx.rinitha@intel.com>,
 Aaron Ma <aaron.ma@canonical.com>, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org
References: <20261202071642.2527605-1-poros@redhat.com>
 <20261202071642.2527605-2-poros@redhat.com>
Content-Language: en-US
From: Ivan Vecera <ivecera@redhat.com>
In-Reply-To: <20261202071642.2527605-2-poros@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

On 12/2/26 08:16, Petr Oros wrote:
> Commit 8a37f9e2ff40 ("ice: move ice_deinit_dev() to the end of deinit
> paths") moved the service task stop and the cancel of the AdminQ event
> waiters from after ice_free_vfs() to the end of ice_remove(). Since then
> a queued or running service task can still walk pf->vsi[] while
> ice_remove_arfs(), ice_unload() and ice_deinit() free the aRFS filters,
> the netdev, the LAG and the VSIs. A last run that takes longer than a
> timer period also arms the service timer again after the stop at the
> end has deleted it, and the timer then fires after the PF is freed.
> 
> Stop the service task and cancel the waiters after ice_free_vfs() again,
> and make that stop final. The new ice_service_task_shutdown() also
> disables the work and shuts the timer down, so a caller that passed the
> ICE_SERVICE_DIS test before the stop can no longer queue the work, and
> a run in progress can no longer arm the timer after its delete. The
> recovery mode branch of ice_remove() gets the same final stop. The stop
> in ice_deinit_dev() stays for its other callers. As
> before that commit, a devlink flash that is still running when the
> driver is removed fails, at the latest when its next AdminQ wait times
> out.
> 
> This only hardens the removal path. ice_devlink_reinit_down() and the
> error paths of ice_probe() and ice_devlink_reinit_up() also tear the PF
> down before they stop the service task, all three are older than that
> commit and are not changed here.
> 
> Found by AI code review. Validated on an E810-C (FW 8.1.1, ICE COMMS
> package 1.3.55.0) with a test-only 12 s delay in ice_sync_fltr_subtask()
> after it took the VSI pointer, armed right before a promisc change and
> rmmod ice. Without this patch KASAN reports a slab-use-after-free in
> ice_vsi_fltr_changed() on the freed main VSI, and the kernel then faults
> in call_timer_fn() on the timer function of the unloaded module. With it
> rmmod waits for the run and nothing is reported. Also tested by removing
> the driver during switchdev sessions and with four VFs bound to iavf. No
> kernel selftests cover this.
> 
> Fixes: 8a37f9e2ff40 ("ice: move ice_deinit_dev() to the end of deinit paths")
> Signed-off-by: Petr Oros <poros@redhat.com>
Reviewed-by: Ivan Vecera <ivecera@redhat.com>

