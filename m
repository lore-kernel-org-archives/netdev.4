Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798798435;
	b=vfyUVK0s1arMy529U/wNaX012ptq5jqYv80VevprU+S0vyu/CgWsniiK8WLAoWVhAOKf
	 JZHZKCzaHgCLdiPoSStxs70PqX9vSzR8Ld5QA0zgymHSDBQ9gwJ0NfhCsU7Ba1JgkQUyW
	 JgteAFfJr0yXGZ6mIi8W3N+uP6s/F9mPYI9Gau1ReU6IboYFbjegQo2Hfj1jLN+Ycy3zc
	 NejFAGF+1gBWKMLYDHowgljn6X6YsI6j+bYV8YEm8uwcJy/4TaOySwrQDnVEi6PDVwmtw
	 lKpH185juTijmlDf5EVDFHJ8bGgyQbZl9APKuab0BdT2x6iaGprDK5aNW3wxdCPcs0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8mIGmqO+URXhzufAtzy5SfUMFTWZVKeB3qPXgytKDwQ=;
	b=QmhqbCzfhp3+pXIcubq0rvYGywqRf+DBRBAgN7RozHaxZlaUprc2VfUJWKF6XNKqm61s
	 68M4yvh1RQuGs7UnX5sdJHt6kZImrVy1dVmKbgtyRXtlDcXI4plDWBTBEUhMqCd7DFgiH
	 mbO6NowVL59g1qLV6ClUSicY5KmpjD/CPp/wsDLoVnIAwN0PRcCGEp3EFtqyC09Vgr9lF
	 QoZZ4kTKlEWRMPdegR7a2xF3BS0DTlXA+jOZKVROQpXxWaDWuMfupsnzShYqvt3KWfggE
	 a6awkdZ/1Hccvqdb2CPX8vOkKS7aC6fcIC5ax0Hxjc8hn+mzWiT/h5kFhUppv2CC+ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0cVvg9W;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E253606A683
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 10:13:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E253606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0cVvg9W
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f154008758so4616788f8f.0
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 02:13:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798798434; x=1799403234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8mIGmqO+URXhzufAtzy5SfUMFTWZVKeB3qPXgytKDwQ=;
        b=p0cVvg9WYk0y1y2dZO47x26ncD10qurbSoeAGfl8R4J7eqVHJQUFNTn6cNgfzfsd/6
         qsp8OAdS5VpY0vBYJtoMdxmG7ZZ1aT3jMndNBfy/y8EFUb9f+hsMAw/lsglHDkkUD0Dv
         fLLICsXrrHDXxheuIXxMhKsGih2qkgPgjScZiN/2C5tDUhh6zyc0iSbDFywzac4uGLcL
         JDMTCpKib7b16GNtCvTazqDyTS04Y/9pUF+6vgkStFxhetWJigzUkbdQUAavPmiT0h0r
         ZTeZExMIDSt0qTYUuZL6M74YkZCMteP8P7ARe7I9XecaZKsDLnNGfnQnzmHglr29w35r
         xi5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798798434; x=1799403234;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8mIGmqO+URXhzufAtzy5SfUMFTWZVKeB3qPXgytKDwQ=;
        b=RxsgHiEC+SHF25lQNtveBTKBVKp/be5G9cELhTgFJp63fHnXg5EjAZ7BARAixc1a11
         jtGWn4M3G2SgfzXCtCDpcoqtLffZ5SGvFSA/fdHljWTZNJsdABIlY/rZbnQ7isGkXYDk
         xYZbpSLwmCcq+yZSOBadSV2v7ZcX3zeAeqPCnaiqB6e+Xi3Wh8iJqOvjSBIP5k+4GQ4M
         HsEPAZBNnbjvxLFo0SLPcPVxxazxhPKwoEEbNbAcoYxpA7zqj+XbzEjiS4slHvkCHZh5
         S30F2dackTD3Bp+GPjiKf08FM6oGcMKxIKVqgbxhl6JI567MDpMLd5KFg9KrfqTo2Y1W
         aF8A==
X-Forwarded-Encrypted: i=1; AL+hErGjE3Fzjl0CouFRmdqTp3v9tiyDeYHLNUnhd8xME+LPnLFbF8u/5Grj0xPeRDnp0esDZhphcaQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4xJpylnrLOL05oazGGNglzdmshkjD9yqFkm/sJ3jodg0c0CoM
	juxutteFeMf+tIRH4NnKK9az+iVVg9bOWlt7KoI/JjIVwt/HkuCpvKFV
X-Gm-Gg: AZFdTZeaaBWy/uf0GeN0APjDi3E+5dfxYUr16H+EFfMdkZ77AckNK+xW6K8KwMjo27U
	4/vewjDDio+L6KlnUikJw/U8h4sTUk41SSwIyVVVqU3HJE/0cZM+pfj5GPu+0AOfEsEY7OZWjMS
	BDPewtp9h2/jQ8N/MI3XLcpgtFlSBQwBnp41dlNrQxJSpr8P7TmmfFnKi8TCJQgqr5izahx7ii0
	ZhlwlRLAyxCbntz55i23cefcEK45aY/odMu16I4FQBIWQrniSeBOlC/3GshnPW5rM3NJS+gMuMA
	SnFhMHR+2Yafqsli0QPGPxKrXqnKGhSTEVtQhWMeWb93sDrq5b2PcUXevREnQriTHjvKRcMfAnu
	dmwz8WnriloqNXxuvUy54ESC/1szB0U4eju8aOVRbxHhr4r9TYLK8b5QD5+8UtN/8oMohQqxoJr
	w5v512Yr+i9UVbZkva6a2KY/qJbucHur44cL7I3LzV9g905XHM5jhfq03XqEd/pMo1+TRXPLsbk
	OZhbY0mx1QzWhkoJ0Bz3saymmnR4ORcmXcGkXFNzZheD6S6fUxgeDEsj6FcltMlbAkaOhy84weK
	w7t6OX9QsQXpqdISDv1W6/2IS9mmXISmHFSUuFSfTo/Vl9Xgcwl3MsffIw==
X-Received: by 2002:a5d:5848:0:b0:4f1:8a0d:7b4f with SMTP id ffacd0b85a97d-4f18a0d817bmr1464809f8f.10.1798798433479;
        Fri, 01 Jan 2027 02:13:53 -0800 (PST)
Received: from ami-laptop ([2a02:27b0:5309:1dc0:43c8:a495:ccc:bc4f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm68531858f8f.26.2027.01.01.02.13.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 02:13:53 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Shahar Shitrit <shshitrit@nvidia.com>,
	netdev@vger.kernel.org,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowang@redhat.com>,
	pabeni@redhat.com
Cc: virtualization@lists.linux.dev,
	parav@nvidia.com,
	yohadt@nvidia.com,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Eugenio =?utf-8?q?P=C3=A9rez?= <eperezma@redhat.com>,
	jgg@ziepe.ca,
	kevin.tian@intel.com,
	kuba@kernel.org,
	andrew+netdev@lunn.ch,
	edumazet@google.com,
	danielj@nvidia.com,
	gal@nvidia.com,
	tariqt@nvidia.com
Subject: Re: [PATCH v2 0/3] virtio_pci: Lock admin virtqueue info across driver bind and unbind
Date: Fri,  1 Jan 2027 11:13:41 +0100
Message-ID: <179879586278.640045.15965305416348055854.virtio-admin-v2-combined@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229161905.37776-1-shshitrit@nvidia.com>
References: <20261229161905.37776-1-shshitrit@nvidia.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Shahar,=0D
=0D
I re-reviewed the v2 series. Re-reviewing 2/3 and 3/3 was=0D
straightforward, as their diffs are unchanged. Patch 1/3 also looks good=0D
for the scenarios covered by my tests, with one limitation already=0D
raised in the Sashiko review (see below).=0D
=0D
I also took the liberty to utilize an LLM to reproduce the three issues=0D
at hand and then test with your three patches. The testing was done on=0D
Hearth, my own KVM-based VMM. The LLM has implemented minimal host-side=0D
admin vq capability - just enough to trigger the code affected. This=0D
also required a small kernel tweak to export an admin vq function which=0D
would otherwise require real hardware.=0D
=0D
See the disclosure below for details on tools used.=0D
=0D
Test setup=0D
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=0D
=0D
All tests used the same minimal PCI virtio device in Hearth and the same=0D
x86 defconfig with KASAN, PROVE_LOCKING, DEBUG_ATOMIC_SLEEP and=0D
FAILSLAB. The device advertised VERSION_1, ADMIN_VQ and INDIRECT_DESC,=0D
with one data virtqueue and an admin virtqueue at index 1, using legacy=0D
INTx. LIST_QUERY and LIST_USE were issued on every probe. Kernel=0D
variants and workloads are listed per patch below.=0D
=0D
Results=0D
=3D=3D=3D=3D=3D=3D=3D=0D
=0D
Console excerpts below omit timestamps; "..." marks elided lines.=0D
=0D
1/3: GFP_ATOMIC under the admin virtqueue lock=0D
----------------------------------------------=0D
=0D
  Kernels:=0D
    unpatched: base f69035c81 (7.4.0-gf69035c81d74), with no test-only=0D
      instrumentation.=0D
    patched: base + the full v2 series (7.4.0-g946fae0223da), with no=0D
      test-only instrumentation.=0D
=0D
  Workload:=0D
    Probe plus 8 unbind/bind cycles of virtio_blk (18 admin commands),=0D
    in three phases: no fault injection, then the same failslab phase in=0D
    both kernels (stacktrace filter on virtqueue_add_split and=0D
    ignore-gfp-wait=3D1), then no injection again.=0D
=0D
  Unpatched:=0D
=0D
    With the unpatched base kernel, the first admin command triggers a=0D
    "BUG: sleeping function called from invalid context" report:=0D
=0D
      BUG: sleeping function called from invalid context at include/linux/s=
ched/mm.h:295=0D
      in_atomic(): 1, irqs_disabled(): 1, non_block: 0, pid: 1, name: swapp=
er/0=0D
      preempt_count: 1, expected: 0=0D
      locks held by swapper/0/1: 2, on CPU#0:=0D
       #0: ffff88800a0871b0 (&dev->mutex){....}-{4:4}, at: __driver_attach+=
0x89/0x1f0=0D
       #1: ffff88800a0876a0 (&vp_dev->admin_vq.lock){....}-{3:3}, at: vp_mo=
dern_admin_cmd_exec+0x336/0x4b0=0D
      Call Trace:=0D
       <TASK>=0D
       dump_stack_lvl+0x5d/0x80=0D
       __might_resched.cold+0x126/0x137=0D
       __kmalloc_noprof+0x54c/0x790=0D
       virtqueue_add_split+0x881/0xce0=0D
       virtqueue_add_sgs+0x113/0x180=0D
       vp_modern_admin_cmd_exec+0x358/0x4b0=0D
       virtio_pci_admin_cmd_list_init+0x12b/0x220=0D
       vp_set_status+0x49/0x60=0D
       virtblk_probe+0xdb8/0x1230=0D
=0D
    The allocation is made with GFP_KERNEL from virtqueue_add_split()=0D
    while admin_vq.lock is held and interrupts are disabled. Lockdep=0D
    also reports the corresponding IRQ lock inversion:=0D
=0D
      WARNING: possible irq lock inversion dependency detected=0D
      ...=0D
      swapper/0/1 just changed the state of lock:=0D
      ffff88800a0876a0 (&vp_dev->admin_vq.lock){-...}-{3:3}, at: vp_modern_=
avq_done+0x88/0x130=0D
      but this lock took another, HARDIRQ-unsafe lock in the past:=0D
       (fs_reclaim){+.+.}-{0:0}=0D
=0D
    Failslab was enabled in both runs with ignore-gfp-wait=3D1, which only=
=0D
    allows allocations without __GFP_WAIT to fail. The unpatched=0D
    GFP_KERNEL allocation was therefore ignored, and all 18 admin=0D
    commands used indirect descriptors.=0D
=0D
  Patched:=0D
=0D
    With the full v2 series applied, the GFP_ATOMIC indirect-table=0D
    allocations were eligible for failslab and failed during phase B.=0D
    The test completed without KASAN, WARNING, lockdep, atomic-sleep or=0D
    panic reports:=0D
=0D
      AVQTEST-KASAN: 0=0D
      AVQTEST-WARNING: 0=0D
      AVQTEST-lockdep: 0=0D
      AVQTEST-atomic-sleep: 0=0D
      AVQTEST-panic: 0=0D
=0D
    The device processed 12 admin commands using indirect descriptors=0D
    and six using direct descriptors. All six direct-descriptor commands=0D
    occurred during the failslab phase and completed through the=0D
    direct-descriptor fallback.=0D
=0D
Caveats:=0D
=0D
This test covers the LIST_QUERY/LIST_USE workload, but it does not cover=0D
scatterlists larger than the ring or the -ENOSPC retry path. In=0D
particular, I have not verified the scenario raised in the Sashiko=0D
review, where an indirect allocation failure could force the=0D
direct-descriptor path to retry when the scatterlist cannot fit in the=0D
ring. I therefore would not consider that concern covered by these=0D
results.=0D
=0D
The nine "-95" probe messages in both kernels are expected=0D
CAP_ID_LIST_QUERY filtering by supported_cmds, not failures of the=0D
tested commands.=0D
=0D
2/3: use-after-free after driver unbind=0D
---------------------------------------=0D
=0D
  Kernels:=0D
    unpatched: base + helper (7.4.0-gc5b6be985d48).=0D
    patched: base + the full v2 series + the same helper=0D
      (7.4.0-gdf28838135d3).=0D
=0D
  Workload:=0D
    With the test-only helper, issue an admin command from a workqueue=0D
    while the driver is bound, unbind the driver, issue another command,=0D
    rebind the driver and issue a final command. Both A/B kernels=0D
    included the same helper.=0D
=0D
  Unpatched:=0D
=0D
    With the unpatched base kernel, KASAN reports a use-after-free in=0D
    vp_modern_admin_cmd_exec() after unbind. The allocation is freed=0D
    through vp_del_vqs() / virtblk_remove():=0D
=0D
      AVQ2-UNBOUND=0D
      BUG: KASAN: slab-use-after-free in vp_modern_admin_cmd_exec+0x2af/0x4=
b0=0D
      Read of size 8 at addr ffff88800a342140 by task kworker/0:2/49=0D
      ...=0D
      Call Trace:=0D
       ...=0D
       vp_modern_admin_cmd_exec+0x2af/0x4b0=0D
       ...=0D
       virtio_pci_admin_cmd_exec_test+0x122/0x190=0D
       ...=0D
       avq_test_work_fn+0x17/0x30 [avq_test]=0D
       ...=0D
      Freed by task 1:=0D
       ...=0D
       kfree+0x241/0x620=0D
       vp_del_vqs+0x118/0x3a0=0D
       virtblk_remove+0xa1/0xe0=0D
       virtio_dev_remove+0x6a/0x100=0D
       ...=0D
       unbind_store+0xa9/0xb0=0D
=0D
    I observed nine KASAN reports; the remaining reports are in=0D
    virtqueue_is_broken, virtqueue_add_sgs and virtqueue_add_split. The=0D
    post-unbind command does not return, rebind wedges, and the VM does=0D
    not shut down cleanly; run.sh times out with exit 124.=0D
=0D
  Patched:=0D
=0D
    With the full v2 series applied, the commands return 0, -EIO and 0=0D
    respectively across the bound, unbound and rebound states:=0D
=0D
      bound:        AVQMOD: exec opcode=3D0x0 ret=3D0=0D
      after unbind: AVQMOD: exec opcode=3D0x0 ret=3D-5=0D
      after rebind: AVQMOD: exec opcode=3D0x0 ret=3D0=0D
=0D
    -EIO after unbind is the expected rejection. The sanitizer summary=0D
    is clean and the guest shuts down cleanly:=0D
=0D
      AVQ2-KASAN: 0=0D
      AVQ2-WARNING: 0=0D
      AVQ2-lockdep: 0=0D
      AVQ2-atomic-sleep: 0=0D
      AVQ2-panic: 0=0D
      reboot: Power down=0D
=0D
3/3: serialize admin virtqueue setup and cleanup=0D
------------------------------------------------=0D
=0D
  Kernels:=0D
    unpatched: base + 1/3 + 2/3 + helper (7.4.0-gb2b90ffcdc08).=0D
    patched: base + the full v2 series + the same helper=0D
      (7.4.0-gdf28838135d3).=0D
=0D
  Workload:=0D
    With preempt=3Dfull (required to make the race reachable on this UP=0D
    guest), 8 threads issue admin commands in a loop while init runs 40=0D
    unbind/bind cycles and samples the triggered and completed counters.=0D
=0D
  Unpatched:=0D
=0D
    Without 3/3, the test froze at cycle 25:=0D
=0D
      AVQ3-SAMPLE: triggered=3D286880 completed=3D286872 last_ret=3D0=0D
      AVQ3-CYCLE-25-BIND-ISSUED=0D
      AVQ3-SAMPLE: triggered=3D286880 completed=3D286872 last_ret=3D0=0D
      AVQ3-STALLED: completed frozen at 286872 during cycle 25=0D
      ...=0D
      AVQ3-WEDGE-SUSPECT: completed frozen at 286872 with loop running=0D
      AVQ3-AFTER-CYCLES:=0D
      AVQ3-SAMPLE: triggered=3D286880 completed=3D286872 last_ret=3D0=0D
=0D
    The final gap is 8, equal to loop_threads, suggesting that all eight=0D
    worker threads are wedged inside exec with commands that never=0D
    completed. The init script still finishes and the VM powers off; the=0D
    wedged kthreads only block themselves. There are no KASAN, WARNING,=0D
    lockdep or atomic-sleep reports.=0D
=0D
  Patched:=0D
=0D
    With 3/3 applied, the workers continued making progress and the=0D
    final gap is zero:=0D
=0D
      AVQ3-ALIVE: completed 436469 -> 509511 with loop running=0D
      AVQ3-AFTER-CYCLES:=0D
      AVQ3-SAMPLE: triggered=3D509684 completed=3D509684 last_ret=3D0=0D
      AVQ3-KASAN: 0=0D
      AVQ3-WARNING: 0=0D
      AVQ3-lockdep: 0=0D
      AVQ3-atomic-sleep: 0=0D
      AVQ3-panic: 0=0D
=0D
    Late commands fail with -EIO instead of wedging, and the guest=0D
    powers off cleanly.=0D
=0D
Disclosure=0D
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=0D
=0D
Hearth is my own Rust-based KVM VMM. The device-model code, guest=0D
module, init scripts and reproduction scripts were created with the help=0D
of the Mistral Vibe agent running on Mistral 5 Flash, Mistral AI. The=0D
kernel patches under test are yours; I reviewed the generated code and=0D
used the instrumentation and test results above to validate the relevant=0D
paths. I can share the VMM changes, guest module and reproduction=0D
scripts if useful.=0D
=0D
Also note that the device is a minimal software model in Hearth, not=0D
real hardware, but the guest-side code paths are the real ones and all=0D
printouts above are from the guest kernel.=0D
=0D
Conclusion=0D
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=0D
=0D
I have not added Tested-by or Reviewed-by tags pending investigation of=0D
the Sashiko concern. I can look into the -ENOSPC retry path and large=0D
scatterlists separately if that would be useful.=0D
=0D
Thanks,=0D
Stjepan=0D
