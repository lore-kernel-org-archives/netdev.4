Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928784;
	b=ZsT3fZWjNf53mJutV9HU5ycncEwED4Cpwi3XCjvm25VFYYjKKcUzcxK9qjAFfMA2rk2V
	 2apPn8UM0DUjYlx3Nv4PaNbSZjYE7UlE1jIDVMLrvNdrlpyfRRaaOPZinMpb1gSuZHwaX
	 +gmI8I0nfrGR/OLLMZ0xqbYh5GG25Z9PDfaiRjkvXPcE9gN/QENb424zaskmsYIN7aYsT
	 3ZMqqOFAb3Ks7wJLO64j1IZvMSRSgu01BsCqHugMavm2gpmOovLwAFcHoHI+OcqErwyWx
	 103r3asN2wcG3KjZ65yrQf5V33tNkzK51WXOPwl3wpW7TNWP7D4Vh7ozd5lQblwqkqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mMhdihuPLUQd+FK1ZKCM1Z7uLtLplERFwS0ET/0C0FE=;
	b=WlCi5FmjwWJLodf6NcWimkPuf0IKv9jEPBdGGXR5rGOHu2ktxSXRgJoejv9xnSJI4eLw
	 6YpJdKaSkI9muoccadnJ34qyJmiLhVW5wLu/pLcE5kEncZcO+y6F4m74ArIW5A47Kb2eV
	 INvzoLMQowOST3dH3pnzgBf6G1uES7dAlK+A9mdv0XaDcT7FG4zrDPouo8Yj1VUwsHQkR
	 2NcqUfVdYr+IWsdjmBGSXvCbuSAKHVCEz3kYr7Qud3cvXWnumObCd4F9pWrxphHaT9EmG
	 Q3Dsuxf+gq9j5dnZKBQjR1R6cXdPVu49BMtZ+v1eFiMTv+gt473XQwOsi5gKY9A0dwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jS0u4IVD;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3BFD606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3BFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jS0u4IVD
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso1235475e9.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:53:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796928782; x=1797533582; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mMhdihuPLUQd+FK1ZKCM1Z7uLtLplERFwS0ET/0C0FE=;
        b=jS0u4IVDuKeEROjR7g2KHdOCDvG4chtvsW/1o2HPXzlA0BBstmRX9GA7S7lozYq4MW
         rvWo0OBc6MW5CedZlTjcVUPDUH1UAcdPq+7OLZ8roN5movlm9GggIyc7xN1mknq5oEi4
         iH0m5YUJignJoFzWSxcYxQ3SS39KzEDh+1ErMYVQggG4GsLOl0XbNMt2oQMwIs6YSDxg
         /uG0MDfHVAm2lD0wq/anuazncxdBIrYTN/2tvfUdEIyt1BHNwDmDtbIDkI66M2C2YItm
         FKHTzpHJNFdiC74RmT+E+mm3/LKit/HH69TaAomvsGQ06kBDjbY8eic5y+llB+2+ZU4H
         E0ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928782; x=1797533582;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mMhdihuPLUQd+FK1ZKCM1Z7uLtLplERFwS0ET/0C0FE=;
        b=xt7Ev98imJVrbF3VuYWTDUhdBwZBk+ADGdrSnxlBsMKkaX/xwyGRfPIJyuN3cGsRGS
         +6u+Xo0q16SdS+0bhEWSPoOHdVka+spYqnHjOmYyVQJpwtd3XnPN3eGvZo2Lz4MRJzP4
         hw7+8Aab2NDF8/50bjA4oKqRYL9pJutZf6zLjp6QK7O8ZnhxfFKblNmiwpnEteHId32W
         lfnaNRw1Iu9CYudLsHodhJBDQzc5TWEfoySxPnSuor8vhOr2yB7DJF2YAm47abJiROO1
         i+CaUgFFJ+G81xiPmo7ga3arXpqwitcw/ugYOcrMVO3Z9PipcrcScjqiFgYFRaaX2lRL
         8QQg==
X-Forwarded-Encrypted: i=1; AL+hErFBcu/cUw1In7HpDSLg6rRbEq1grXqfxkbrTo6LN0Pl8G4i3un7v/dpH1bN3b2Jx3zOAA+TTKc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RPEICl7hgE25sC7aVDqULD3vDWqyDmCNsJTBx3PstpQFTo0Wg
	iSQRvgUjYnLcdFRvVj9UpqKg+mn91fG13jmN44E3mhNvItkDKYP9mMDR
X-Gm-Gg: AZFdTZe1b4YpeltGh0OFVPaznJMG4N7MqyNU2XxwRjRYgz51jyftMaAbfqM7vJq2zmF
	+BzSj1aIdLs6Xl5mSH5S6BPEo65CofU2scK1ylOw/oMNCqfhPP0uisE8DkJyg70OIjNi2oSATQg
	Ik768OwOdSmPL6waUk+sM86RyLy6l4FYrLbsopR9W0ewKkbDBDCtVWJ3icvhRLeGpro800ITIQc
	vlAp1wQ1OaalEey5vji8deBj7S+6tGkdFDU9pjx3O14IX4LC+Zpy+OcqYW1WbaJPwseEIzwe9Oy
	e4ac1bPbfqTNvwbPId7HN87ettH+qtmm43GbWGUbeuE2UKa8Zm/8kPllQtZmjj7KDEjTRu6VECv
	/ixlLhV3qPDy+TlK06MytREG67LJ8Y5/aKFQONLokQ7dFBikbam4/e4S5MmJT2vCp6zekhtQf9z
	VQ+gvuxszQ4vtYVILLAsDSOylLV3af5gpgwDvJjYaix9WZYjnXxr3+VATF96k+u6RjcNDhmjX4U
	QWHCe1EcIr6pEjNI+EgAZ8ERQt9Z1NwULFmvIBiOBghO5yECVHEkxl1gqvaeHOibFaFediWcaqx
	Z3YgRAVE3g9joZKroQr4Ya94r1nghTMQl1A=
X-Received: by 2002:a05:600c:6814:b0:4bc:1d27:6912 with SMTP id 5b1f17b1804b1-4bc27bbd387mr5010245e9.34.1796928781848;
        Thu, 10 Dec 2026 10:53:01 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:58ac:63c1:646f:5db9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a33c66sm3641265e9.3.2026.12.10.10.52.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:53:01 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/2] vsock: Let the host load BPF programs into the guest
Date: Thu, 10 Dec 2026 19:52:52 +0100
Message-ID: <20261210185254.555018-1-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This series lets a VMM trace a guest kernel with BPF from the host. The
host sends bpf() commands over vsock, a loader built into the guest
kernel runs them, and the host reads the programs' ring buffers
straight from guest memory. Nothing runs in guest userspace, and events
cost the guest no exits and no copies.

At boot, after the late initcalls, and if the command line has
bpf_loader.enable=1, a kernel thread connects to the host on vsock port
191 and answers requests in turn: run a bpf() command through
kern_sys_bpf(), as the light skeletons do; give a ring buffer's pages;
or close an fd a command returned. The protocol is in
include/uapi/linux/vsock_bpf.h.

For example, to load an empty fentry program, Hearth sends a le32
length of 164, then this request:

   off  field                     value
     0  op                        1    VSOCK_BPF_OP_BPF
     4  arg                       5    BPF_PROG_LOAD
     8  attr_size                 112
    12  nr_bufs                   2
    16  bufs[0].attr_off, .len    8, 16    insns
    24  bufs[1].attr_off, .len    16, 4    license
    32  attr: prog_type           26   BPF_PROG_TYPE_TRACING
          insn_cnt                2
          insns, license          0    filled in by the guest
          expected_attach_type    24   BPF_TRACE_FENTRY
          attach_btf_id           the BTF ID of the traced function
   144  buffer 0                  r0 = 0; exit
   160  buffer 1                  "GPL"

The loader copies the attr into a zeroed union bpf_attr, points insns
and license at the buffers, and calls kern_sys_bpf(). A shorter attr
reads as zeroes, and a longer one is taken if its tail is zero, as with
bpf().

A whole session, for one tp_btf program that writes each exec's comm
to a ring buffer:

  host (VMM)                              guest
                                          kthread: connect(2, 191)
            <---- vsock REQUEST ---------
            ----- vsock RESPONSE ------->
  BPF_MAP_CREATE, RINGBUF 64 KiB  ------>  kern_sys_bpf()
            <---- map_fd ----------------
  OP_RINGBUF map_fd  ------------------->  bpf_map_get_pages(),
                                           keeps a map reference
            <---- 18 page addresses -----
  BPF_PROG_LOAD, insns + "GPL"  -------->  kern_sys_bpf()
            <---- prog_fd ---------------
  BPF_RAW_TRACEPOINT_OPEN prog_fd  ----->  kern_sys_bpf()
            <---- link_fd ---------------

                    events: no messages, no exits
                                          exec -> program runs,
                                          record in the ring buffer
  reads the producer position,
  the record, and writes the
  consumer position, all in
  guest memory

  OP_CLOSE link_fd  -------------------->  close_fd(): detached
            <---- 0 ---------------------
  OP_CLOSE prog_fd  -------------------->  close_fd(): freed
            <---- 0 ---------------------

Each request and reply is a le32 length and the struct, one at a time.
The ring buffer's pages stay allocated, for later programs too, until
the host closes map_fd.

Patch 1 adds map_get_pages, a map operation that gives the struct pages
mmap() would map, in the same order; ring buffers implement it. Patch 2
is the loader.

Tested on x86-64 under KVM with Hearth [1], a small Rust VMM whose
vsock device is the host end:

 - tp_btf, fentry and fexit programs, several at once, sharing a ring
   buffer;
 - ring buffers of 64 KiB, 4 MiB and 64 MiB;
 - loading, attaching, detaching and unloading programs while the
   guest runs, from Hearth's QMP monitor; a reload is the new programs
   loaded and attached, then the old ones unloaded, and a load the
   verifier rejects leaves the running ones as they were;
 - cost per event in the guest, against a 671 ns getppid(): an empty
   fentry program adds 27 ns, fexit 45 ns, tp_btf/sys_enter 57 ns.

Prior work: Leonardi et al. [3] inject BPF programs from the host
through a guest agent on virtio-serial, which forwards their events;
virtio-trace [4] spliced ftrace pages to the host through a guest
agent too; and Joel Fernandes suggested the VMM pass BPF programs to
the guest for paravirtualised scheduling [5]. I found no loader in the
guest kernel.

Why not an agent, then? It needs no kernel change, but needs a working
guest userspace, starts only after init, can be killed, and copies
every event out. Nor is the guest's userspace always the host's to
change, as Joel Fernandes noted for Android guests [6]. Here the guest
kernel cooperates once, by building the loader in.

Questions:

 1. vsock, or a dedicated virtio device? I wrote that first [2]; it
    works the same, but needs a device ID and VMMs that implement it.
 2. The guest runs what whoever listens on the host's port 191 sends.
    The loader is built in but off unless the command line enables it,
    and its port, settable with bpf_loader.port, stays in the reserved
    range, which with vhost-vsock only a privileged host process can
    bind. Is that enough or should it refuse to run in confidential
    guests (TDX, SEV-SNP)? I haven't explored this topic deeper.
 3. Is map_get_pages the right interface? I have gone through several
    iterations here and I may be a bit out of my depth with all the
    solutions, so I kept this one as a fair compromise. A scatterlist
    sounds natural here, but would suit a dedicated virtio device
    (question 1) better than vsock.

Limitations: built in only, as kern_sys_bpf() is in the BPF_INTERNAL
namespace; fds inside a bpf() attr are not checked against those the
loader created; one connection, with no reconnect, so programs do not
survive live migration; the verifier log is not returned, as it is
written with copy_to_user().

The code and changelogs were written with an AI coding assistant
(Claude Opus 5.5, in Claude Code), from my design and directions; I
have reviewed the code line-by-line and made several improvements from
the original. I know vsock and virtio well, but had not worked with
BPF's kernel internals before, so there I relied on the assistant more
than I would like: map_get_pages, the use of kern_sys_bpf(), and the
handling of the attr and the fds deserve a closer look from BPF
reviewers. The idea for this came over a weekend when I was thinking
of a solution to more easily trace Hearth guests (something I do often
for my technical writing).

Above all, I would like to know whether there is interest in having
something like this upstream, before I invest more time in it.

[1] https://github.com/StjepanPoljak/Hearth/tree/vsock-bpf
[2] https://github.com/StjepanPoljak/linux-virtio-bpf/compare/v7.4-rc1...virtio-bpf-fentry
[3] https://doi.org/10.3390/fi18100555
[4] https://lore.kernel.org/all/20120724023657.6600.52706.stgit@ltc189.sdl.hitachi.co.jp/
[5] https://lore.kernel.org/all/CAEXW_YR5weKdRD3DfJCUPr4eyXtj=HgTqw0=oV_0Kh2VDVhDdg@mail.gmail.com/
[6] https://lore.kernel.org/all/6595bee6.e90a0220.57b35.76e9@mx.google.com/

Stjepan Poljak (2):
  bpf: Add a map_get_pages map operation
  vsock: Add an experimental BPF loader for the host

 .../admin-guide/kernel-parameters.txt         |  16 +
 include/linux/bpf.h                           |  10 +
 include/uapi/linux/vsock_bpf.h                |  78 +++++
 kernel/bpf/ringbuf.c                          |  16 +
 kernel/bpf/syscall.c                          |  12 +
 net/vmw_vsock/Kconfig                         |  11 +
 net/vmw_vsock/Makefile                        |   1 +
 net/vmw_vsock/bpf_loader.c                    | 308 ++++++++++++++++++
 8 files changed, 452 insertions(+)
 create mode 100644 include/uapi/linux/vsock_bpf.h
 create mode 100644 net/vmw_vsock/bpf_loader.c


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.53.0

